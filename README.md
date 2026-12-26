# ESRO website: architecture revision

MAC5013 Cloud Computing, final project. Chai Yan Bin, 26058602.

This repository holds everything needed to rebuild the revised website, and the evidence behind the report. The site is a PHP and MySQL website that shows global development statistics.

![Revised architecture](diagrams/revised-architecture-after.png)

## Project numbers

| Item | Value |
| --- | --- |
| Last digit of student ID (d) | 2 |
| Users to support at once (N) | 60 |
| Monthly budget cap (B) | USD 110 |
| Region | us-east-1 |

## Results

| Measure, 60 users for 10 minutes | Target | Baseline | Revised |
| --- | --- | --- | --- |
| p95 response time | 800 ms or less | 2,520 ms | 4.3 ms |
| Failed pages | Below 1% | 53.45% (9,010 of 16,856) | 0% (0 of 35,912) |
| Requests per second | None set | 27.9 | 59.8 |
| Monthly cost | USD 110 or less | USD 95.25 | USD 104.83 |

- Extra servers were ready 4 min 30 s after the load began.
- In a timed restore, the site was working again after 14 min 29 s, with 2 min 29 s of data lost.

AWS Pricing Calculator estimates: [baseline](https://calculator.aws/#/estimate?id=e8ce65c5fb3a058386d85fcbf409e72509b08f4a) and [revised](https://calculator.aws/#/estimate?id=5859b2c085c5ba31dab1313394a813c159de78bc).

## What is in this repository

| Folder | Contents |
| --- | --- |
| `templates/` | Four CloudFormation templates |
| `website/` | The changed PHP pages and the script that installs them |
| `load-test/` | The k6 script, the script that runs it, and the raw results |
| `designed-not-deployed/` | Settings the lab account refused |
| `diagrams/` | Baseline and revised architecture |
| `screenshots/` | Evidence, numbered as in the report |
| `report/` | The final report |

## How to deploy

### Before you start

You need the AWS Academy Cloud Architecting Capstone Project lab, completed up to the working baseline:

- the Project VPC with public, private web and private database subnets in two Availability Zones
- the security groups `ALBSG`, `Inventory-App` and `ExampleDB-SG`
- the load balancer `web-alb`
- the RDS for MySQL database `countries-db`, with its password managed in Secrets Manager and the country data imported
- the `Project-LT` launch template and the `Inventory-App-Role` role

The course's `Example.zip` and `Countrydatadump.sql` files are not included here. They are supplied in the lab.

The templates contain default IDs from the original account. **Replace them with your own when you create each stack.** No password is stored in any file.

### Step 1. Build the server image

Keep the NAT gateway for this step, because the server downloads PHP and the course files.

1. Open `website/install-site.sh`. Change `db_host` and `secret` to your database address and secret name.
2. Start one server from `Project-LT` in a private web subnet, and wait for it to finish installing.
3. Connect with Session Manager. Create `install-site.sh` on the server, paste the contents in, and run it with `sudo bash install-site.sh`. It should end with `INSTALLED`.
4. Create an image (AMI) from the server and name it `esro-web-v1`. Terminate the server when the image is available.

### Step 2. Protect the database

In RDS, modify `countries-db`:

- deployment: Multi-AZ
- backup retention: 7 days

### Step 3. Create the log bucket

1. Create a stack from `templates/audit-logs.yaml`. Leave `CreateTrail` as `no` if your account refuses CloudTrail.
2. Copy the `BucketForLoadBalancerLogs` output into the access log setting of `web-alb`.

### Step 4. Replace the NAT gateway with private endpoints

1. Create a stack from `templates/endpoints.yaml`.
2. From a web server, check that Session Manager and the website still work.
3. Remove the `0.0.0.0/0` route from the private web route table, delete the NAT gateway and release its Elastic IP address.

### Step 5. Deploy the web tier

1. Delete the baseline Auto Scaling group `web-asg` and the port 80 listener on `web-alb`. The template creates its own.
2. Create a stack from `templates/web-tier.yaml`. Choose both private web subnets, and enter your image ID, database address and secret name. In the lab it finished in 43 seconds.
3. Check that the target group `esro-web-tg` shows two healthy servers.

### Step 6. Add the alarms

Create a stack from `templates/alarms.yaml`. Enter the last part of your load balancer's ARN.

### Step 7. Check the site

Open `http://<your load balancer address>/query.php` and run a query. To see where a result came from, run this on a web server twice:

```bash
curl -s -i -d selection=Q2 localhost/query2.php | grep X-Result-From
```

The first answer should be `database` and the second `saved`.

## How to repeat the load test

1. Start a `t2.micro` Amazon Linux server in the same VPC, in a subnet with internet access, and install [k6](https://k6.io/). Give it the `Inventory-App` security group as well, because the private endpoints accept only that group and Session Manager needs them.
2. Copy `load-test.js` and `run-test.sh` to it.
3. Run:

```bash
export SITE=http://<your load balancer address>
nohup bash run-test.sh revised-final 60 10m > /dev/null 2>&1 &
```

`nohup` keeps the test running if the Session Manager window times out. Results are written to `results/`.

| Result files | Test |
| --- | --- |
| `baseline` | Original site, 60 users |
| `revised` | First revised test, 60 users |
| `normal` | Revised site at normal load, 6 users |
| `revised-final` | Final test with the faster scaling alarm, 60 users |

Each test has a `.txt` summary and a `-raw.csv.gz` file with every request.

## How to remove everything

Delete the stacks in this order: `alarms`, `web-tier`, `endpoints`, `audit-logs`. Then delete the database, the image and its snapshot, and terminate the load-test server. The log bucket is kept on purpose, so empty and delete it by hand.

The lab account refuses `autoscaling:DeletePolicy`, so the `web-tier` stack may stop with an error. Delete `esro-web-asg`, the listener, `esro-web-tg` and `esro-web-lt` by hand, then delete the stack again and choose to keep those resources.

## Known limits

- HTTPS, the web firewall, CloudTrail and the narrower server role are designed but not deployed, because the lab account refused them.
- The site must not hold personal data in this Region. The report explains why.
