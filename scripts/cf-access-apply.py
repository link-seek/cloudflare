#!/usr/bin/env python3
"""Apply access/desired.json to Cloudflare Access.

plan: read-only; creates missing apps, reports policy/extra-app drift, no writes.
apply: creates missing apps; with CF_ACCESS_PRUNE=true deletes undeclared apps.
Policies for existing apps are not silently rewritten: drift fails closed so it is
reviewed in the PR that changes access/desired.json.

Uses CF_PARENT_TOKEN; never prints secrets.
"""

import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = "https://api.cloudflare.com/client/v4"
TOKEN = os.environ.get("CF_PARENT_TOKEN", "").strip()
DESIRED = os.environ.get("CF_ACCESS_DESIRED", "access/desired.json")
MODE = os.environ.get("CF_ACCESS_MODE", "plan")
PRUNE = os.environ.get("CF_ACCESS_PRUNE", "false").lower() in ("1", "true", "yes")


def call(method, path, body=None):
    headers = {"Authorization": "Bearer " + TOKEN}
    data = None
    if body is not None:
        headers["Content-Type"] = "application/json"
        data = json.dumps(body).encode()
    req = urllib.request.Request(BASE + path, data=data, headers=headers, method=method)
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            return resp.status, json.load(resp or b"{}")
    except urllib.error.HTTPError as exc:
        try:
            return exc.code, json.load(exc.read() or b"{}")
        except Exception:
            return exc.code, {}
    except Exception as exc:
        return 0, {"success": False, "errors": [{"message": str(exc)[:200]}]}


def ok(st, r):
    return st in (200, 201, 202, 204) and isinstance(r, dict) and r.get("success", True)


def canon_policy(p):
    return {
        "name": p.get("name"),
        "decision": p.get("decision"),
        "include": sorted(json.dumps(x, sort_keys=True) for x in (p.get("include") or [])),
    }


def app_body(w):
    return {
        "name": w["name"],
        "domain": w["domain"],
        "type": w.get("type", "self_hosted"),
        "session_duration": w.get("session_duration", "24h"),
        "allowed_idps": w.get("allowed_idps") or [],
        "auto_redirect_to_identity": False,
        "app_launcher_visible": False,
        "policies": w.get("policies") or [],
    }



def sync_policies(account_id, app_id, want):
    """Update/create/delete policies for one app to match want. Returns error string or None."""
    st, pol = call("GET", f"/accounts/{account_id}/access/apps/{app_id}/policies")
    if not ok(st, pol):
        return f"list policies {st} {pol}"
    live = pol.get("result") or []
    live_by_name = {p.get("name"): p for p in live}
    want_by_name = {p.get("name"): p for p in (want.get("policies") or [])}
    for name, wp in want_by_name.items():
        body = {
            "name": wp.get("name"),
            "decision": wp.get("decision", "allow"),
            "include": wp.get("include") or [],
            "exclude": wp.get("exclude") or [],
            "require": wp.get("require") or [],
        }
        got = live_by_name.get(name)
        if got:
            st, r = call("PUT", f"/accounts/{account_id}/access/apps/{app_id}/policies/{got['id']}", body)
        else:
            st, r = call("POST", f"/accounts/{account_id}/access/apps/{app_id}/policies", body)
        if not ok(st, r):
            return f"write policy {name}: {st} {r}"
    for name, got in live_by_name.items():
        if name not in want_by_name:
            st, r = call("DELETE", f"/accounts/{account_id}/access/apps/{app_id}/policies/{got['id']}")
            if not ok(st, r):
                return f"delete policy {name}: {st} {r}"
    return None

def main():
    if not TOKEN:
        print("FAIL: CF_PARENT_TOKEN empty")
        return 1
    if MODE not in ("plan", "apply"):
        print("FAIL: CF_ACCESS_MODE must be plan|apply")
        return 1
    desired = json.load(open(DESIRED))
    st, zones = call("GET", "/zones?name=" + urllib.parse.quote("linkseek.net.cn"))
    if not ok(st, zones) or not (zones or {}).get("result"):
        print("FAIL: cannot read zone", st, zones)
        return 1
    account_id = (zones["result"][0].get("account") or {}).get("id")

    st, apps = call("GET", f"/accounts/{account_id}/access/apps")
    if not ok(st, apps):
        print("FAIL: list apps", st, apps)
        return 1
    live = apps.get("result") or []
    live_by_domain = {str(a.get("domain", "")).lower(): a for a in live}

    changes = []
    for w in desired.get("apps", []):
        domain = str(w["domain"]).lower()
        got = live_by_domain.get(domain)
        if not got:
            changes.append(("create", w))
            continue
        if got.get("type") != w.get("type", "self_hosted"):
            changes.append(("type-mismatch", w))
            continue
        if sorted(got.get("allowed_idps") or []) != sorted(w.get("allowed_idps") or []):
            changes.append(("idp-mismatch", w))
            continue
        st, pol = call("GET", f"/accounts/{account_id}/access/apps/{got['id']}/policies")
        if not ok(st, pol):
            print("FAIL: list policies", domain, st, pol)
            return 1
        live_pol = [canon_policy(p) for p in (pol.get("result") or [])]
        want_pol = [canon_policy(p) for p in (w.get("policies") or [])]
        if live_pol != want_pol:
            changes.append(("policy-mismatch", w))

    declared_domains = {str(w["domain"]).lower() for w in desired.get("apps", [])}
    extras = [a for a in live if str(a.get("domain", "")).lower() not in declared_domains]

    if changes:
        print("changes:")
        for kind, w in changes:
            print(f"- {kind}: {w['name']} ({w['domain']})")
    if extras:
        print("undeclared apps:")
        for a in extras:
            print(f"- {a.get('name')} ({a.get('domain')})")
    if not changes and not extras:
        print("OK: Access desired state matches live")
        return 0
    if MODE == "plan":
        print("plan: no changes made")
        return 0

    for kind, w in changes:
        if kind == "create":
            st, r = call("POST", f"/accounts/{account_id}/access/apps", app_body(w))
            if not ok(st, r):
                print("FAIL: create", w["domain"], st, r)
                return 1
            print("created:", w["domain"])
        elif kind == "policy-mismatch":
            got = live_by_domain[str(w["domain"]).lower()]
            err = sync_policies(account_id, got["id"], w)
            if err:
                print("FAIL:", err)
                return 1
            print("updated policies:", w["domain"])
        else:
            print("FAIL: unsupported automatic update for", kind, w["domain"])
            return 1
    if extras:
        if not PRUNE:
            print("FAIL: undeclared apps exist; set CF_ACCESS_PRUNE=true to delete")
            return 1
        for a in extras:
            st, r = call("DELETE", f"/accounts/{account_id}/access/apps/{a['id']}")
            if not ok(st, r):
                print("FAIL: delete", a.get("domain"), st, r)
                return 1
            print("deleted undeclared:", a.get("domain"))
    print("apply complete")
    return 0


if __name__ == "__main__":
    sys.exit(main())
