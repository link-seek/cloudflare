# AGENTS.md

## 边界

- 本仓是 Cloudflare 边缘状态的唯一真源。
- 不管理 K8s 应用、不管理 Workers/Pages 业务代码。
- 应用仓只写 Ingress/TLS；DNS/Access/WAF 只写这里。

## 变更协议

- 默认只读：PR 只能跑 `plan` / `dry-run`。
- `apply` 只能 `workflow_dispatch` 且 `confirm=yes`，禁止 `pull_request_target`。
- 禁止把 `CF_PARENT_TOKEN`、service token、Terraform state 写入仓库或日志。
- 禁止 dashboard 手改；紧急改动后必须补 PR。
- 一个 PR 只改一个域/一类资源，DNS 和 Access 分开评审。

## 验收

- DNS 迁移：`terraform plan` 必须 0 add / 0 change / 0 destroy。
- WAF 迁移：`dry-run` 与现网一致。
- Access：plan 只列变更，apply 后 host 必须能被浏览器打开并命中登录页。
