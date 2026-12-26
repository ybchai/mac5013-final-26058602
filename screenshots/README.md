# Screenshots

Numbers match the report. `F` files are figures in the report body. `A` files are figures in Appendix A.

Black boxes cover a network address and a temporary key ID.

| Figure | File | What it shows |
| --- | --- | --- |
| 2 | [F2-cloudtrail-last-seconds-test-aws-refused.png](F2-cloudtrail-last-seconds-test-aws-refused.png) | CloudTrail in the last seconds of the test: AWS refused 24 of the 27 DescribeDBInstances calls shown (E7) |
| 3 | [F3-web-server-cpu-peaked-at-42.png](F3-web-server-cpu-peaked-at-42.png) | Web server CPU peaked at 42%, and CPU credits fell only from about 34 to 31 (E7) |
| 6 | [F6-web-server-before-after-internet-route.png](F6-web-server-before-after-internet-route.png) | A web server before and after its internet route was removed: the query works both times (E17) |
| 7 | [F7-healthy-servers-during-60-user-tests.png](F7-healthy-servers-during-60-user-tests.png) | Healthy servers during both 60-user tests, which began at 14:28 and 15:25 UTC (E9) |
| 8 | [F8-final-60-user-test-targets-met.png](F8-final-60-user-test-targets-met.png) | Final 60-user test: both targets met (E8) |
| A1 | [A01-all-seven-capstone-tasks-passed-35.png](A01-all-seven-capstone-tasks-passed-35.png) | All seven Capstone tasks passed, 35/35 |
| A2 | [A02-countries-db-connectivity-login-held-secret.png](A02-countries-db-connectivity-login-held-secret.png) | countries-db connectivity, with the login held in a secret managed by RDS |
| A3 | [A03-secret-secrets-manager-value-hidden.png](A03-secret-secrets-manager-value-hidden.png) | The secret in Secrets Manager, with its value hidden |
| A4 | [A04-project-vpc-six-subnets-two-availability.png](A04-project-vpc-six-subnets-two-availability.png) | Project VPC: six subnets in two Availability Zones, an internet gateway and one NAT gateway |
| A5 | [A05-nat-gateway-public-subnet-1.png](A05-nat-gateway-public-subnet-1.png) | The NAT gateway, in Public Subnet 1 |
| A6 | [A06-data-import-web-server-through-session.png](A06-data-import-web-server-through-session.png) | Data import from a web server through Session Manager |
| A7 | [A07-population-query-opened-through-load-balancer.png](A07-population-query-opened-through-load-balancer.png) | The population query, opened through the load balancer address |
| A8 | [A08-launch-template-project-lt-t2-micro.png](A08-launch-template-project-lt-t2-micro.png) | Launch template Project-LT: t2.micro, no SSH key pair |
| A9 | [A09-web-asg-two-servers-wanted-limits.png](A09-web-asg-two-servers-wanted-limits.png) | web-asg: two servers wanted, limits of two and four, two subnets |
| A10 | [A10-scaling-policy-keep-average-cpu-at.png](A10-scaling-policy-keep-average-cpu-at.png) | Scaling policy: keep average CPU at 50% |
| A11 | [A11-two-healthy-servers-one-us-east.png](A11-two-healthy-servers-one-us-east.png) | Two healthy servers, one in us-east-1a and one in us-east-1b |
| A12 | [A12-k1-database-encryption-using-aws-rds.png](A12-k1-database-encryption-using-aws-rds.png) | K1: database encryption is on, using the aws/rds key |
| A13 | [A13-k1-neither-web-server-disk-encrypted.png](A13-k1-neither-web-server-disk-encrypted.png) | K1: neither web server disk is encrypted |
| A14 | [A14-k2-web-alb-active-only-http.png](A14-k2-web-alb-active-only-http.png) | K2: web-alb is active and has only an HTTP listener on port 80 |
| A15 | [A15-k3-albsg-accepts-ports-80-443.png](A15-k3-albsg-accepts-ports-80-443.png) | K3: ALBSG accepts ports 80 and 443 from the internet |
| A16 | [A16-k3-inventory-app-accepts-traffic-only.png](A16-k3-inventory-app-accepts-traffic-only.png) | K3: Inventory-App accepts traffic only from ALBSG, with no rule for port 22 |
| A17 | [A17-k3-exampledb-sg-accepts-port-3306.png](A17-k3-exampledb-sg-accepts-port-3306.png) | K3: ExampleDB-SG accepts port 3306 only from Inventory-App |
| A18 | [A18-k4-rotation-every-7-days.png](A18-k4-rotation-every-7-days.png) | K4: rotation is on, every 7 days |
| A19 | [A19-k5-no-cloudtrail-trail-exists.png](A19-k5-no-cloudtrail-trail-exists.png) | K5: no CloudTrail trail exists |
| A20 | [A20-k5-load-balancer-access-logs-are.png](A20-k5-load-balancer-access-logs-are.png) | K5: load balancer access logs are off |
| A21 | [A21-k6-automated-backups-are-kept-one.png](A21-k6-automated-backups-are-kept-one.png) | K6: automated backups are kept for one day |
| A22 | [A22-k7-web-server-role-includes-readonlyaccess.png](A22-k7-web-server-role-includes-readonlyaccess.png) | K7: the web server role includes ReadOnlyAccess |
| A23 | [A23-k8-no-waf-attached-load-balancer.png](A23-k8-no-waf-attached-load-balancer.png) | K8: no WAF is attached to the load balancer |
| A24 | [A24-k6-summary-p95-252-s-5345.png](A24-k6-summary-p95-252-s-5345.png) | k6 summary: p95 of 2.52 s and 53.45% bad pages, so both targets were missed |
| A25 | [A25-first-web-server-4651-empty-settings.png](A25-first-web-server-4651-empty-settings.png) | First web server: 4,651 empty settings and 4,651 error 500s |
| A26 | [A26-second-web-server-4359-empty-settings.png](A26-second-web-server-4359-empty-settings.png) | Second web server: 4,359 empty settings and 4,359 error 500s |
| A27 | [A27-no-server-was-added-during-test.png](A27-no-server-was-added-during-test.png) | No server was added during the test (15:50 to 16:00). The entries at 14:50 and 14:52 are the two stopped servers being replaced |
| A28 | [A28-database-cpu-during-test-07-50.png](A28-database-cpu-during-test-07-50.png) | Database CPU during the test (07:50 to 08:00 UTC) looked the same as before and after it |
| A29 | [A29-prebuilt-image-esro-web-v1.png](A29-prebuilt-image-esro-web-v1.png) | The prebuilt image esro-web-v1 |
| A30 | [A30-esro-web-tier-deployed-clean-start.png](A30-esro-web-tier-deployed-clean-start.png) | esro-web-tier deployed from a clean start, 22:17:23 to 22:18:06 |
| A31 | [A31-two-healthy-servers-after-deployment-one.png](A31-two-healthy-servers-after-deployment-one.png) | Two healthy servers after that deployment, one in each Availability Zone |
| A32 | [A32-lab-refuses-delete-scaling-policy-so.png](A32-lab-refuses-delete-scaling-policy-so.png) | The lab refuses to delete a scaling policy, so the previous copy was removed by hand |
| A33 | [A33-first-revised-test-60-users-p95.png](A33-first-revised-test-60-users-p95.png) | First revised test, 60 users: p95 of 4.5 ms, no bad page out of 35,881 |
| A34 | [A34-normal-load-6-users-598-requests.png](A34-normal-load-6-users-598-requests.png) | Normal load, 6 users: 5.98 requests a second, used for C2 |
| A35 | [A35-first-test-servers-ready-at-22.jpg](A35-first-test-servers-ready-at-22.jpg) | First test: servers ready at 22:36:15, 7 min 20 s after the load began, and removed from 22:56 once it ended |
| A36 | [A36-final-test-faster-alarm-servers-ready.png](A36-final-test-faster-alarm-servers-ready.png) | Final test with the faster alarm: servers ready at 23:29:53, 4 min 30 s after the load began at 23:25:23 |
| A37 | [A37-first-q1-comes-database-second-saved.png](A37-first-q1-comes-database-second-saved.png) | The first Q1 comes from the database and the second from the saved copy |
| A38 | [A38-server-1-added-during-test-17.png](A38-server-1-added-during-test-17.png) | Server 1, added during the test: 17 database queries |
| A39 | [A39-server-2-added-during-test-7.png](A39-server-2-added-during-test-7.png) | Server 2, added during the test: 7 database queries |
| A40 | [A40-server-3-5-database-queries.png](A40-server-3-5-database-queries.png) | Server 3: 5 database queries |
| A41 | [A41-server-4-4-database-queries.png](A41-server-4-4-database-queries.png) | Server 4: 4 database queries |
| A42 | [A42-database-cpu-stays-between-about-35.png](A42-database-cpu-stays-between-about-35.png) | Database CPU stays between about 3.5% and 7%, as in the baseline (final test 15:25 to 15:35 UTC) |
| A43 | [A43-esro-web-disks-are-encrypted-aws.png](A43-esro-web-disks-are-encrypted-aws.png) | Both esro-web disks are encrypted with aws/ebs. The other disks belong to servers being retired and the load generator |
| A44 | [A44-database-encrypted-aws-rds-standby-us.png](A44-database-encrypted-aws-rds-standby-us.png) | The database is encrypted with aws/rds and has a standby in us-east-1b |
| A45 | [A45-before-web-servers-route-internet-through.png](A45-before-web-servers-route-internet-through.png) | Before: the web servers’ route to the internet through NAT |
| A46 | [A46-after-only-local-route-s3-endpoint.png](A46-after-only-local-route-s3-endpoint.png) | After: only the local route and the S3 endpoint remain |
| A47 | [A47-nat-gateway-deleted.png](A47-nat-gateway-deleted.png) | The NAT gateway is deleted |
| A48 | [A48-private-endpoints-built-by-endpoints-yaml.png](A48-private-endpoints-built-by-endpoints-yaml.png) | The private endpoints, built by endpoints.yaml |
| A49 | [A49-log-bucket-blocks-all-public-access.png](A49-log-bucket-blocks-all-public-access.png) | The log bucket blocks all public access; the start of its policy is shown |
| A50 | [A50-365-day-lifecycle-rule-covers-whole.png](A50-365-day-lifecycle-rule-covers-whole.png) | The 365-day lifecycle rule covers the whole bucket |
| A51 | [A51-web-alb-sends-access-logs-bucket.png](A51-web-alb-sends-access-logs-bucket.png) | web-alb sends its access logs to the bucket |
| A52 | [A52-access-log-files-delivered-bucket.png](A52-access-log-files-delivered-bucket.png) | Access log files delivered to the bucket |
| A53 | [A53-lab-refuses-cloudtrail-createtrail.png](A53-lab-refuses-cloudtrail-createtrail.png) | The lab refuses cloudtrail:CreateTrail |
| A54 | [A54-backups-are-kept-7-days-at.png](A54-backups-are-kept-7-days-at.png) | Backups are kept for 7 days. At 21:48 the latest restore time was 21:40 |
| A55 | [A55-role-own-secret-policy-covers-every.png](A55-role-own-secret-policy-covers-every.png) | The role’s own secret policy covers every secret in the account |
| A56 | [A56-lab-refuses-remove-readonlyaccess.png](A56-lab-refuses-remove-readonlyaccess.png) | The lab refuses to remove ReadOnlyAccess |
| A57 | [A57-lab-refuses-narrower-secret-policy.png](A57-lab-refuses-narrower-secret-policy.png) | The lab refuses the narrower secret policy |
| A58 | [A58-first-five-alarms-belong-new-design.png](A58-first-five-alarms-belong-new-design.png) | The first five alarms belong to the new design; the last two belong to the old baseline group |
| A59 | [A59-baseline-estimate-usd-9525-month.png](A59-baseline-estimate-usd-9525-month.png) | Baseline estimate: USD 95.25 a month |
| A60 | [A60-revised-estimate-usd-10483-month.jpg](A60-revised-estimate-usd-10483-month.jpg) | Revised estimate: USD 104.83 a month |
| A61 | [A61-two-t2-micro-servers-one-year.jpg](A61-two-t2-micro-servers-one-year.jpg) | Two t2.micro servers on a one-year Compute Savings Plan, no upfront: USD 12.12 a month |
| A62 | [A62-multi-az-db-t3-micro-reserved.png](A62-multi-az-db-t3-micro-reserved.png) | Multi-AZ db.t3.micro reserved for one year, no upfront: USD 17.45 a month |
| A63 | [A63-tags-web-server.png](A63-tags-web-server.png) | Tags on a web server |
| A64 | [A64-tags-database.png](A64-tags-database.png) | Tags on the database |
| A65 | [A65-tags-load-balancer.png](A65-tags-load-balancer.png) | Tags on the load balancer |
| A66 | [A66-tags-vpc.png](A66-tags-vpc.png) | Tags on the VPC |
| A67 | [A67-lab-refuses-search-tag-editor-needs.png](A67-lab-refuses-search-tag-editor-needs.png) | The lab refuses the search that Tag Editor needs |
| A68 | [A68-waf-selected-lab-refuses-wafv2-createwebacl.png](A68-waf-selected-lab-refuses-wafv2-createwebacl.png) | With WAF selected, the lab refuses wafv2:CreateWebACL |
| A69 | [A69-without-waf-lab-refuses-cloudfront-createdistribution.png](A69-without-waf-lab-refuses-cloudfront-createdistribution.png) | Without WAF, the lab refuses cloudfront:CreateDistribution |
| A70 | [A70-restore-was-requested-at-14-28.png](A70-restore-was-requested-at-14-28.png) | The restore was requested at 14:28:12 |
| A71 | [A71-copy-holds-data-up-06-25.png](A71-copy-holds-data-up-06-25.png) | The copy holds data up to 06:25:43 UTC, which is 14:25:43 in Malaysia |
| A72 | [A72-web-servers-returned-data-restored-database.png](A72-web-servers-returned-data-restored-database.png) | Both web servers returned data from the restored database by 06:42:41 UTC, which is 14:42:41 in Malaysia |
| A73 | [A73-page-restored-database-opened-through-load.png](A73-page-restored-database-opened-through-load.png) | The page on the restored database, opened through the load balancer |
| A74 | [A74-site-was-then-switched-back-original.png](A74-site-was-then-switched-back-original.png) | The site was then switched back to the original database |
| A75 | [A75-lab-meter-26-december-2026-usd.png](A75-lab-meter-26-december-2026-usd.png) | The lab meter on 26 December 2026: USD 1.90 used |
