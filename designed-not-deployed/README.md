# Designed, not deployed

The lab account refused these settings, so they are ready but were never run. Values in angle brackets are filled in at deployment.

| File | Requirement | What the lab refused | How it would be tested |
| --- | --- | --- | --- |
| `config-1-cloudfront.json` | K2, HTTPS | `cloudfront:CreateDistribution` | Open the site on port 80 and check that it redirects to HTTPS |
| `config-1-waf-rate-rule.json` | K8, abuse protection | `wafv2:CreateWebACL` | Send requests from one address above the limit and check that they are blocked |
| `config-2-web-server-role.json` | K7, least privilege | `iam:DetachRolePolicy`, `iam:PutRolePolicy` | Read the site's secret (allowed), then any other secret (denied) |
| `config-3-cloudtrail.yaml` | K5, audit trail | `cloudtrail:CreateTrail` | Change a tag, then find that action in the log files |

- The WAF rule starts by only counting requests. Its action changes from `Count` to `Block` after the limit is adjusted to real traffic.
- `config-3-cloudtrail.yaml` is already part of `templates/audit-logs.yaml`. It is built only when the `CreateTrail` setting is `yes`.
- The errors are in `screenshots/`, figures A53, A56, A57, A68 and A69.
