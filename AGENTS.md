# AGENTS.md

## 边界

- 本仓是 Cloudflare 边缘状态的唯一真源。
- 管理 DNS、Access、域名/证书清单。
- **不管理 WAF / rate limit / bot fight**；使用 Cloudflare 平台默认，另立 ADR 前不写自定义规则。
- 不管理 K8s 应用、不管理 Workers/Pages 业务代码。
- 应用仓只写 Ingress/TLS；DNS/Access 只写这里。

## 变更协议

- 默认只读：PR 只能跑 `plan` / `check`。
- `apply` 只能 `workflow_dispatch` 且 `confirm=yes`，禁止 `pull_request_target`。
- 禁止把 `CF_PARENT_TOKEN`、service token、Terraform state 写入仓库或日志。
- 禁止 dashboard 手改；紧急改动后必须补 PR。
- 一个 PR 只改一个域/一类资源，DNS 和 Access 分开评审。

## 验收

- DNS：`terraform plan` 必须 0 add / 0 change / 0 destroy。
- Access：`cf-access-check` 必须覆盖 live；`cf-access-apply plan` 无差异。
- 任何“线上有、仓里没有”的资源必须进 PR 或被显式删除，不允许长期漂移。
