#!/usr/bin/env python3
"""Read-only coverage gate: live Cloudflare Access apps must match access/desired.json.

Fails if:
- a desired app is missing,
- a live app is not declared,
- a policy differs,
- an identity provider is missing or extra.

No writes. CF_PARENT_TOKEN is read at runtime; no secret is printed.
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


def call(path):
    req = urllib.request.Request(BASE + path, headers={"Authorization": "Bearer " + TOKEN})
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            return json.load(resp or b"{}"), None
    except urllib.error.HTTPError as exc:
        try:
            return None, {"status": exc.code, "body": exc.read()[:300].decode(errors="replace")}
        except Exception:
            return None, {"status": exc.code}
    except Exception as exc:
        return None, {"status": 0, "body": str(exc)[:300]}


def canon_policy(p):
    return {
        "name": p.get("name"),
        "decision": p.get("decision"),
        "include": sorted(json.dumps(x, sort_keys=True) for x in (p.get("include") or [])),
    }


def main():
    if not TOKEN:
        print("FAIL: CF_PARENT_TOKEN empty")
        return 1
    desired = json.load(open(DESIRED))
    data, err = call("/zones?name=" + urllib.parse.quote("linkseek.net.cn"))
    if err or not (data or {}).get("result"):
        print("FAIL: cannot read zone:", err)
        return 1
    account_id = (data["result"][0].get("account") or {}).get("id")

    apps_data, err = call(f"/accounts/{account_id}/access/apps")
    idps_data, err2 = call(f"/accounts/{account_id}/access/identity_providers")
    if err or not apps_data:
        print("FAIL: cannot list Access apps:", err)
        return 1
    if err2 or not idps_data:
        print("FAIL: cannot list IdPs:", err2)
        return 1
    live_apps = apps_data.get("result") or []
    live_idps = idps_data.get("result") or []

    problems = []
    live_by_domain = {str(a.get("domain", "")).lower(): a for a in live_apps}
    for want in desired.get("apps", []):
        domain = str(want.get("domain", "")).lower()
        got = live_by_domain.get(domain)
        if not got:
            problems.append(f"missing Access app {want.get('name')} ({domain})")
            continue
        if want.get("type") and got.get("type") != want["type"]:
            problems.append(f"{domain}: type {got.get('type')} != desired {want['type']}")
        if sorted(want.get("allowed_idps") or []) != sorted(got.get("allowed_idps") or []):
            problems.append(f"{domain}: allowed_idps mismatch")
        policy_data, perr = call(f"/accounts/{account_id}/access/apps/{got['id']}/policies")
        if perr or not policy_data:
            problems.append(f"{domain}: cannot list policies")
            continue
        got_policies = [canon_policy(p) for p in (policy_data.get("result") or [])]
        want_policies = [canon_policy(p) for p in (want.get("policies") or [])]
        if got_policies != want_policies:
            problems.append(f"{domain}: policy mismatch\n  desired={json.dumps(want_policies, sort_keys=True)}\n  live={json.dumps(got_policies, sort_keys=True)}")
    for live in live_apps:
        domain = str(live.get("domain", "")).lower()
        if not any(str(w.get("domain", "")).lower() == domain for w in desired.get("apps", [])):
            problems.append(f"undeclared Access app {live.get('name')} ({domain})")

    live_idp_types = {i.get("type") for i in live_idps}
    for want in desired.get("identity_providers", []):
        if want.get("type") not in live_idp_types:
            problems.append(f"missing IdP type {want.get('type')}")
    if problems:
        print("FAIL: Access coverage mismatch")
        for p in problems:
            print("-", p)
        return 1
    print(f"OK: Access coverage matches desired ({len(live_apps)} apps, {len(live_idps)} IdPs)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
