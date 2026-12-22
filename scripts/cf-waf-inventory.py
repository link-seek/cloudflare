#!/usr/bin/env python3
"""Read-only WAF/ruleset inventory for all managed zones.

Needs CF_TOKEN with zone:read + zone WAF read. The workflow mints a child token
with cf-mint.py, so CF_PARENT_TOKEN is never used directly here.
"""

import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = "https://api.cloudflare.com/client/v4"
TOKEN = os.environ.get("CF_TOKEN", "").strip()
ZONES = ["linkseek.net.cn", "xieyucheng.top", "yingxin.net.cn"]
OUT = os.environ.get("CF_WAF_OUT", "inventory/waf.json")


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


def main():
    if not TOKEN:
        print("FAIL: CF_TOKEN empty")
        return 1
    os.makedirs(os.path.dirname(OUT) or ".", exist_ok=True)
    report = {"zones": {}, "errors": []}
    for zname in ZONES:
        data, err = call("/zones?name=" + urllib.parse.quote(zname))
        if err or not (data or {}).get("result"):
            report["errors"].append({"zone": zname, "endpoint": "zone", "error": err})
            continue
        z = data["result"][0]
        zid = z["id"]
        rows, page = [], 1
        while True:
            data, err = call(f"/zones/{zid}/rulesets?per_page=50&page={page}")
            if err or not data:
                report["errors"].append({"zone": zname, "endpoint": "rulesets", "error": err})
                break
            batch = data.get("result") or []
            rows.extend(batch)
            info = data.get("result_info") or {}
            if page >= (info.get("total_pages") or 1) or not batch:
                break
            page += 1
        report["zones"][zname] = {"id": zid, "rulesets": rows}
    with open(OUT, "w") as f:
        json.dump(report, f, indent=2, sort_keys=True)
    print(f"waf inventory written: {OUT}; rulesets={sum(len(v['rulesets']) for v in report['zones'].values())}; errors={len(report['errors'])}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
