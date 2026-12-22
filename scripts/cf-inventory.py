#!/usr/bin/env python3
"""Read-only Cloudflare inventory for the CF edge repo.

Collects DNS, Access apps/policies/IdPs, zone rulesets, Worker routes and Pages projects.
Writes inventory/live.json and inventory/summary.md. Never prints tokens or secret values.
Some endpoints are permission-gated; failures are recorded in `errors`, not fatal.
"""

import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request
from collections import Counter

BASE = "https://api.cloudflare.com/client/v4"
ZONES = ["linkseek.net.cn", "xieyucheng.top", "yingxin.net.cn"]
TOKEN = os.environ.get("CF_PARENT_TOKEN", "").strip()
OUT_DIR = os.environ.get("CF_INVENTORY_DIR", "inventory")


def call(method, path, body=None):
    headers = {"Authorization": "Bearer " + TOKEN}
    data = None
    if body is not None:
        headers["Content-Type"] = "application/json"
        data = json.dumps(body).encode()
    req = urllib.request.Request(BASE + path, data=data, headers=headers, method=method)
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


def get_all(path):
    """Yield `result` across pages."""
    sep = "&" if "?" in path else "?"
    page = 1
    while True:
        data, err = call("GET", f"{path}{sep}per_page=100&page={page}")
        if err:
            return [], err
        rows = data.get("result") or []
        for row in rows:
            yield row
        info = data.get("result_info") or {}
        if page >= (info.get("total_pages") or 1):
            return
        page += 1


def main():
    if not TOKEN:
        print("FAIL: CF_PARENT_TOKEN empty")
        return 1
    os.makedirs(OUT_DIR, exist_ok=True)
    report = {"generated_at": "", "zones": {}, "account": {}, "errors": []}

    # Account id comes from the first zone.
    data, err = call("GET", "/zones?name=" + urllib.parse.quote(ZONES[0]))
    if err or not (data or {}).get("result"):
        print("FAIL: cannot read zones:", err)
        return 1
    account_id = (data["result"][0].get("account") or {}).get("id")
    report["account"] = {"id": account_id}

    all_dns = []
    for zname in ZONES:
        data, err = call("GET", "/zones?name=" + urllib.parse.quote(zname))
        if err or not (data or {}).get("result"):
            report["errors"].append({"zone": zname, "endpoint": "zone", "error": err})
            continue
        zone = data["result"][0]
        zid = zone["id"]
        items = list(get_all(f"/zones/{zid}/dns_records"))
        records, rerr = items, None
        if rerr:
            report["errors"].append({"zone": zname, "endpoint": "dns", "error": rerr})
        else:
            for r in records:
                r["_zone"] = zname
                all_dns.append(r)
        routes, rerr = list(get_all(f"/zones/{zid}/workers/routes"))
        if rerr:
            report["errors"].append({"zone": zname, "endpoint": "workers_routes", "error": rerr})
        rulesets, rerr = list(get_all(f"/zones/{zid}/rulesets"))
        if rerr:
            report["errors"].append({"zone": zname, "endpoint": "rulesets", "error": rerr})
        report["zones"][zname] = {
            "id": zid,
            "dns": records,
            "workers_routes": routes,
            "rulesets": rulesets,
        }

    access, err = call("GET", f"/accounts/{account_id}/access/apps")
    apps = (access or {}).get("result") or []
    if err:
        report["errors"].append({"endpoint": "access_apps", "error": err})
    for app in apps:
        data, err = call("GET", f"/accounts/{account_id}/access/apps/{app['id']}/policies")
        app["policies"] = (data or {}).get("result") or []
        if err:
            report["errors"].append({"endpoint": f"access_policies/{app['id']}", "error": err})
    idps, err = call("GET", f"/accounts/{account_id}/access/identity_providers")
    report["account"]["access_apps"] = apps
    report["account"]["identity_providers"] = (idps or {}).get("result") or []
    if err:
        report["errors"].append({"endpoint": "identity_providers", "error": err})

    # Pages projects (no secrets; names/domains only).
    pages, err = call("GET", f"/accounts/{account_id}/pages/projects")
    report["account"]["pages_projects"] = (pages or {}).get("result") or []
    if err:
        report["errors"].append({"endpoint": "pages_projects", "error": err})

    report["dns"] = all_dns
    from datetime import datetime, timezone
    report["generated_at"] = datetime.now(timezone.utc).isoformat()

    with open(os.path.join(OUT_DIR, "live.json"), "w") as f:
        json.dump(report, f, indent=2, sort_keys=True)

    counts = Counter((r["_zone"], r["type"]) for r in all_dns)
    lines = ["# Cloudflare inventory", "", f"Generated: {report['generated_at']}", ""]
    lines.append("## DNS")
    lines.append("")
    lines.append("| zone | type | count |")
    lines.append("|---|---:|---:|")
    for (z, t), n in sorted(counts.items()):
        lines.append(f"| {z} | {t} | {n} |")
    lines += ["", "## Access", "", f"- applications: {len(apps)}", f"- identity providers: {len(report['account']['identity_providers'])}"]
    lines += ["", "## Workers / Pages", "", f"- worker routes: {sum(len(v['workers_routes']) for v in report['zones'].values())}", f"- Pages projects: {len(report['account']['pages_projects'])}"]
    if report["errors"]:
        lines += ["", "## Errors", ""] + [f"- {json.dumps(e)}" for e in report["errors"]]
    with open(os.path.join(OUT_DIR, "summary.md"), "w") as f:
        f.write("\n".join(lines) + "\n")

    print(f"inventory written: {OUT_DIR}/live.json, {OUT_DIR}/summary.md")
    print(f"dns={len(all_dns)} access_apps={len(apps)} idps={len(report['account']['identity_providers'])} errors={len(report['errors'])}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
