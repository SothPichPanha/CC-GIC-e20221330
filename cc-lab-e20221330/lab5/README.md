# Cloud Lab 5 Submission — AWS Database Lab

Copy this template to `cc-lab-YOUR_ID/lab5/README.md` in your student repository. Follow [the lab instructions](lab5-instruction.md) and save your screenshots in `lab5/images/` with the file names below. This report is the single document that holds all your screenshots. Each heading labels the screenshot under it.

- **Student name: soth Pichpanha
- **Student ID: e20221330
- **Learner Lab user name: sothpichpanha
- **Date completed: 27-11-2026

Make sure resource names, statuses and endpoints are readable in every screenshot. Never show your database passwords or the AWS access key, secret key or session token.

---

## 1. Security Group Rules

`aws-database-options-security-group` with its inbound rules (SSH port 22, Custom TCP ports 8000 and 5173) and its outbound rule.

![Security group rules](images/01-security-group.png)

## 2. EC2 Instance Running

`aws-database-options-lab-instance` in the **Running** state with `aws-database-options-security-group` attached.

![EC2 instance running](images/02-ec2-running.png)

## 3. S3 Bucket

Your `clab-imagestore-…` bucket with its public access settings and bucket policy visible.

![S3 bucket permissions](images/03-s3-bucket.png)

## 4. RDS DB Instance

`aws-dbo-sql` with the status **Available** and its endpoint visible.

![RDS DB instance](images/04-rds-sql.png)

## 5. Aurora DB Status

The `aws-dbo-aurora` cluster with the status **Available** and its writer and reader endpoints visible.

![Aurora DB status](images/05-aurora-cluster.png)

## 6. DynamoDB Table

The `posts` table with the status **Active** and its partition key `post_id` visible.

![DynamoDB table](images/06-dynamodb-table.png)

## 7. Application Configuration and Testing

The EC2 instance terminal after `npm start`, showing that the application started.

![Application started in the terminal](images/07-app-start.png)

The application running in your browser at `http://54.90.79.114:5173`, with the address bar visible.

![Application in the browser](images/08-app-browser.png)

Optional: the signup or login page and a sample post. Delete the image line below if you did not take this screenshot.

![Signup and sample post](images/10-signup-post.png)

## 8. Final Infrastructure

One collage of the resources you created: EC2 instance, security group, RDS and Aurora databases, DynamoDB table and S3 bucket.

![Final infrastructure](images/09-final-infrastructure.png)

## Errors and troubleshooting (optional)

Screenshots of any error messages you met, and what you did about them.

---

## Questions

1. Signup writes to the Aurora **writer** endpoint and login reads from the **reader** endpoint. Your cluster has no Aurora Replica. Which instance answers the reader endpoint, and why does the application still work?

   - **Instance answering the reader endpoint:** The **primary (writer) DB instance** (`aws-dbo-aurora-instance-1`).
   - **Why the application still works:** When an Aurora DB cluster has no Aurora Replicas (read replicas), Aurora automatically points the **reader endpoint** to the **primary writer instance**. Because the writer instance holds all committed data (and Aurora instances share a single distributed cluster storage volume), any user account written during signup is immediately available when login queries the reader endpoint.

2. A post is split between the `user_post` table in RDS and the `posts` table in DynamoDB. What does each one store, and how does `/get_posts` join them?

   - **RDS (`user_post` table):** Stores the **relational mapping** between a user and their posts—linking the author (`username`) to each generated `post_id`.
   - **DynamoDB (`posts` table):** Stores the **actual post content** (such as the post title, text content, and optional S3 media URL), indexed by the partition key `post_id` (String).
   - **How `/get_posts` joins them:** Because RDS (MySQL) and DynamoDB are two separate database engines, a SQL `JOIN` cannot span across them. Instead, `/get_posts` performs an **application-level join**:
     1. It queries the `user_post` table in RDS to fetch the `username` and `post_id` entries.
     2. For each `post_id`, it looks up the corresponding item in the DynamoDB `posts` table and merges the relational author metadata with the post content before returning the combined list to the frontend.

3. The post ID is the username followed by the time (`%H:%M:%S`). What happens if the same user publishes two posts in the same second, or on two different days at the same time?

   Because `post_id` only combines `username` and time of day (`%H:%M:%S`) without a date or unique identifier (such as a UUID or Unix timestamp), both situations generate the **exact same `post_id`** (a key collision):
   - **In DynamoDB (`posts`):** Writing with `PutItem` using an existing `post_id` partition key **silently overwrites** the previous post item, causing the earlier post's content to be lost.
   - **In RDS (`user_post`):** If `post_id` is enforced as a primary key or `UNIQUE` key, the second insert fails with a **duplicate key error** (leaving the write failing or inconsistent with DynamoDB); if `post_id` is not unique, multiple rows in `user_post` will point to the same overwritten item in DynamoDB.

4. Why does the post content go into DynamoDB instead of a SQL table, according to the lab's database design?

   - **Polyglot persistence (using the right database for each workload):** RDS/Aurora (relational SQL) is used for structured, relational records with fixed schemas (`users` and `user_post`), while **DynamoDB** (NoSQL key-value/document store) is used for **semi-structured, variable-length post content** (text, titles, and optional media links).
   - **Benefits for post content:** DynamoDB provides a **flexible schema** (posts can easily have optional fields like media attachments without schema migrations), **consistent low-latency lookups** by `post_id`, and **seamless horizontal scalability** as the volume of posts and read/write traffic grows, keeping large content payloads out of the relational database.

5. The `users` table stores the password exactly as the user typed it, and the S3 bucket allows anyone to read its objects. Name one risk of each choice.

   - **Storing plaintext passwords in `users`:** If an attacker gains access to the database, a database backup/snapshot, or application logs (for example via SQL injection or leaked credentials), **all users' passwords are exposed in plain readable form**, allowing immediate account takeover and credential-stuffing attacks against users who reuse passwords on other sites. Passwords should always be stored using a salted, slow cryptographic hash (e.g., bcrypt or Argon2).
   - **Allowing public read access (`s3:GetObject` for `*`) on the S3 bucket:** **Anyone on the internet can directly access and download objects** from the bucket without authentication if they know or guess an object key. Private or sensitive user-uploaded media cannot be restricted to authorized users, and external hotlinking or scraping can also increase unexpected S3 data transfer costs. Instead, the bucket should remain private and serve files through time-limited **pre-signed URLs** or **CloudFront**.



- [x] EC2 instance terminated and `aws-database-options-security-group` deleted.
- [x] RDS instance `aws-dbo-sql` and Aurora cluster `aws-dbo-aurora` deleted.
- [x] S3 bucket emptied and deleted.
- [x] DynamoDB table `posts` deleted.