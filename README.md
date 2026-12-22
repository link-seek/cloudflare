# cloudflare

Cloudflare 边缘状态唯一真源。这里只放账户/区域级声明，不放应用部署。

## 范围

- DNS 记录（`terraform/dns.tf`，全部 zone）
- Access application / policy / IdP（`access/desired.json` + `cf-access-apply`）
- 域名与证书清单

**WAF 不在本仓管理**：使用 Cloudflare 平台默认托管规则，不声明自定义 WAF / rate limit / bot fight。若将来需要，另立 ADR 再加，避免“为了纳管而纳管”。

不在这里：Workers/Pages 业务代码、K8s 应用 Deployment/Service、应用 Secret。

## 密钥

- `CF_PARENT_TOKEN`：org secret，只在 workflow 运行时读取。
- `PROD_HCLOUD_AK/SK`：Terraform state 的 OBS 凭据。
- 任何 token / State / tfstate / 私钥都不进仓。

## 变更流程

1. 改声明（Terraform / access desired）；
2. PR：只读 `plan` / `check`；
3. 人工确认；
4. `workflow_dispatch` 以 `mode=apply` + `confirm=yes` 执行；
5. 事后 `iac-cloudflare` / `cf-access-check` 必须无差异。

禁止 dashboard 手改；紧急改动必须当天补 PR。

## 迁移历史

- 2026-12：从 `link-seek/infra`（已 archived）迁出 DNS/Access 职责。
- 2026-12：DNS 49 条全量 import，`terraform plan` 0 差异。
- 2026-12：Access 5 apps / 2 IdPs 写入 `access/desired.json`，coverage gate 通过。
- 2026-12：删除未使用的 WAF 管理；Cloudflare 默认托管规则保持不动。
