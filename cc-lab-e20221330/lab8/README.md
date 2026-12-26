# Cloud Lab 8 Submission — Cost Estimation

Copy this template to `cc-lab-YOUR_ID/lab8/README.md` in your own repository. Follow [the instructions](lab8-instruction.md). Put your screenshots in `lab8/images/` and your CSV export in `lab8/estimate.csv`.

- **Student name: soth Pichpanha
- **Student ID: e20221330
- **Learner Lab user name: sothpichpanha
- **Date completed: 26-12-2026
- **Public estimate link:** https://calculator.aws/#/estimate?id=5134e8394473a46cba0f0a22b3336f21db749558
- **CSV export:** [estimate.csv](estimate.csv)

---

## 1. Services added

![My Estimate with three services](images/01-services-added.png)

## 2. Load balancer configuration

![Elastic Load Balancing configuration](images/02-load-balancer.png)

## 3. EC2 configuration

![EC2 configuration](images/03-ec2.png)

## 4. Cost summary

![Estimate summary](images/04-summary.png)

| Service | Monthly cost (USD) | 12-month cost (USD) |
|---|---:|---:|
| Elastic Load Balancing | 51.47 | 617.64 |
| Amazon EC2 | 32.1925 | 386.31 |
| Amazon RDS for MySQL | 285.07 | 3420.84 |
| **Total** | 368.73 | 4424.76 |

## 5. CSV export

![CSV export](images/05-csv-export.png)

## 6. Shared link

![Share dialog](images/06-share-link.png)

---

## Answer

1. **Amazon RDS for MySQL costs the most** in this estimate. This is because it uses a **db.m6g.large** instance with **100 GB of General Purpose SSD (gp2) storage**, and it is deployed in **Multi-AZ** mode.

2. Changing RDS from **Multi-AZ** to **Single-AZ** would reduce the RDS cost from approximately **$285.07 to $142.54 per month**, saving about **$142.53 per month**. The tradeoff is the loss of the automatic standby database in a second Availability Zone, so the database has less availability and will not provide the same automatic failover protection. During an AZ failure or planned maintenance, application interruption and recovery time are more likely.

3. With **Daily spike traffic**, the EC2 workload runs **1 t4g.small instance as the baseline** and adds a second instance only during the **2-instance peak for 8 hours 30 minutes**. This costs less than running 2 instances continuously because the second instance is needed and charged only during its limited peak period instead of all month.

4. Estimating an architecture before deployment helps compare service and configuration choices, identify unexpected expenses, set a realistic budget, and select a cost-effective design. It also makes it possible to evaluate tradeoffs such as availability, performance, storage, and redundancy before creating AWS resources.

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.