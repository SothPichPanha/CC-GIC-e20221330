# Cloud Lab 6 Submission — S3 Events with AWS Lambda

Copy this template to `cc-lab-YOUR_ID/lab6/README.md` in your own repository. Follow [the instructions](lab6-instruction.md). Put your screenshots in `lab6/images/` and your function code in `lab6/lambda_function.py`.

- **Student name: soth Pichpanha
- **Student ID: e20221330
- **Learner Lab user name: sothpichpanha
- **Date completed: 11-12-2026

---

## Files sorted by type

![Uploaded file moved into its type folder](images/01-s3-organized.png)

Which files did you upload, and which folders did the function create?

## CloudWatch logs

![CloudWatch log events](images/02-cloudwatch-logs.png)

## Function code

My function code is in [lambda_function.py](lambda_function.py).

---

## Answer

1. When I click **Upload**, the S3 console sends the file to **Amazon S3**, which stores it in the bucket. The bucket's event notification is configured for `ObjectCreated:Put`, so S3 sends an event to **AWS Lambda**. Lambda starts the function and passes it the event, including the bucket and object key. The function uses the S3 API to copy the file into a folder named for its extension, delete the original, list the files, and print a count. The Lambda runtime sends the function's output to **Amazon CloudWatch Logs**, where it appears in the function's log stream.

2. The trigger is limited to **PUT** so the function handles the uploaded object but does not run again when it copies that object into its new folder. **All object create events** also includes copy-created objects (and other creation methods such as POST and multipart upload completion). The function's own copy would then trigger it again. Since the copied key already includes the extension folder, another run can attempt to copy an object onto itself and then delete it, causing errors or data loss.

3. `LabRole` needs two categories of permissions: **S3 access** to read/list objects and copy and delete them (including `s3:GetObject`, `s3:ListBucket`, `s3:PutObject`, and `s3:DeleteObject`); and **CloudWatch Logs access** so Lambda can create log groups/streams and write log events (for example, `logs:CreateLogGroup`, `logs:CreateLogStream`, and `logs:PutLogEvents`). Separately, the S3 bucket must be allowed to invoke the Lambda function.

4. **AWS Lambda** runs my code on AWS-managed, on-demand compute infrastructure, so I do not manage or start a server. I pay based on the number of requests and the compute time used (the duration and memory allocated); I may also incur charges for related services such as S3 storage/requests and CloudWatch Logs.

## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] Lambda function deleted.
- [x] S3 bucket emptied and deleted.