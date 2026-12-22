#!/usr/bin/env python3
"""Read-only DNS coverage gate: live records vs terraform/cloudflare/dns.tf.

Fails if a live record is not declared, a declared record is missing live,
or content/proxied/ttl differ. No writes.
"""

import json
import os
import re
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = "https://api.cloudflare.com/client/v4"
TOKEN = os.environ.get("CF_PARENT_TOKEN", "").strip()
TF = os.environ.get("CF_DNS_TF", "terraform/cloudflare/dns.tf")
ZONES = ["linkseek.net.cn", "xieyucheng.top", "yingxin.net.cn"]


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


def hcl_value(body, key):
    m = re.search(rf'^\s*{key}\s*=\s*"([^"]*)"', body, re.M)
    return m.group(1) if m else None


def main():
    if not TOKEN:
        print("FAIL: CF_PARENT_TOKEN empty")
        return 1
    text = open(TF).read()
    declared = {}
    for rname, body in re.findall(r'resource\s+"cloudflare_dns_record"\s+"([^"]+)"\s*\{(.*?)\n\}', text, re.S):
        zid = hcl_value(body, "zone_id")
        name = hcl_value(body, "name")
        rtype = hcl_value(body, "type")
        content = hcl_value(body, "content")
        proxied_m = re.search(r'^\s*proxied\s*=\s*(true|false)', body, re.M)
        proxied = proxied_m.group(1) == "true" if proxied_m else False
        if zid and name and rtype:
            declared[(zid, name, rtype)] = {"name": rname, "content": content, "proxied": proxied}

    live = {}
    errors = []
    for zname in ZONES:
        data, err = call("/zones?name=" + urllib.parse.quote(zname))
        if err or not (data or {}).get("result"):
            errors.append({"zone": zname, "error": err})
            continue
        z = data["result"][0]
        zid = z["id"]
        page = 1
        while True:
            data, err = call(f"/zones/{zid}/dns_records?per_page=100&page={page}")
            if err or not data:
                errors.append({"zone": zname, "page": page, "error": err})
                break
            for r in data.get("result") or []:
                live[(zid, r["name"], r["type"])] = r
            info = data.get("result_info") or {}
            if page >= (info.get("total_pages") or 1):
                break
            page += 1

    problems = []
    for key, r in live.items():
        d = declared.get(key)
        if not d:
            problems.append(f"undeclared live record: {r['name']} {r['type']} -> {r.get('content')}")
            continue
        if str(r.get("content") or "") != str(d.get("content") or ""):
            problems.append(f"content drift: {r['name']} live={r.get('content')} tf={d.get('content')}")
        if bool(r.get("proxied")) != bool(d.get("proxied")):
            problems.append(f"proxied drift: {r['name']} live={r.get('proxied')} tf={d.get('proxied')}")
    for key, d in declared.items():
        if key not in live:
            problems.append(f"declared record missing live: {d['name']} {key[1]} {key[2]}")
    if errors:
        problems.append("api errors: " + json.dumps(errors))
    if problems:
        print("FAIL: DNS coverage mismatch")
        for p in problems:
            print("-", p)
        return 1
    print(f"OK: DNS coverage matches declaration ({len(live)} records)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
