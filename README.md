# cloudflare

Cloudflare 边缘状态**唯一真源**。这里只放账户/区域级声明，不放应用部署。

## 范围

- DNS 记录（`terraform/dns.tf`，全部 zone）
- Access application / policy / IdP（`terraform/access.tf` 或 `scripts/cf-access-apply.py`）
- WAF / rulesets / rate limits（`edge/*.json` + `scripts/cf-edge-apply.py`）
- 域名与证书清单

不在这里：Workers/Pages 业务代码、K8s 应用 Deployment/Service、应用 Secret。

## 密钥

- `CF_PARENT_TOKEN`：org secret，只在 workflow 运行时读取。
- `PROD_HCLOUD_AK/SK`：Terraform state 的 OBS 凭据。
- 任何 token / State / tfstate / 私钥都不进仓。

## 变更流程

1. 改声明（Terraform / edge JSON）；
2. PR：只读 `plan` / `dry-run`；
3. 人工确认；
4. `workflow_dispatch` 以 `mode=apply` + `confirm=yes` 执行；
5. 事后 `drift-check` 必须无差异。

禁止 dashboard 手改；紧急改动必须当天补 PR。

## 迁移历史

- 2026-12：从 `link-seek/infra`（已 archived）迁出 DNS/WAF/Access 职责。
- 2026-12：`cognee.linkseek.net.cn` Access + DNS 在此声明。
