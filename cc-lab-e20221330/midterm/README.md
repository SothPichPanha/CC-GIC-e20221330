# Midterm Practical Exam — Variant 11 (Two-Tier Canteen Menu: Web Server and Private RDS)

- **Student name: soth Pichpanha
- **Student ID: e20221330
- **Learner Lab user name: sothpichpanha
- **Date completed: 4-12-2026

## 1. VPC, Route Tables & DB Subnet Group
![shop-vpc subnets and the private route table](images/01-shop-vpc-db-routes.png)

## 2. Security Group Chaining
![shopdb-sg allows 3306 from shopweb-sg only](images/02-shopdb-sg-inbound.png)

## 3. Private RDS MySQL
![shop-db connectivity](images/03-shop-db-connectivity.png)
![shop-db configuration](images/04-shop-db-configuration.png)
![Endpoint resolves to a private address](images/05-endpoint-private-dns.png)

## 4. Locked Credentials
![db.cnf root-only and the query](images/06-credentials-locked.png)

## 5. Menu Page from the Database
![menu.html with 4 dishes](images/07-menu-page.png)
![5th dish appears after re-rendering](images/08-new-dish-live.png)

## 6. README Question
**Why shop-web can reach 10.85.x.x and your laptop cannot (1–3 sentences):**
`10.85.x.x` is a private IP address inside `shop-vpc-vpc` (`10.85.0.0/16`), and `shop-db` has **Publicly accessible** set to **No** inside private subnets (`shop-db-rt` has only a `local` route and no Internet Gateway). Because `shop-web` runs inside the same VPC and belongs to `shopweb-sg`, it can reach `shop-db` over the VPC `local` route and pass `shopdb-sg`'s inbound rule on TCP port `3306`. Your laptop is on the public internet outside the VPC, where `10.85.x.x` is not routable and `shopdb-sg` denies all external connections.

## Clean-Up Confirmation
- [x] `shop-db` (no final snapshot), `shop-web`, `shop-db-subnets`, `shopdb-sg`, `shopweb-sg`,