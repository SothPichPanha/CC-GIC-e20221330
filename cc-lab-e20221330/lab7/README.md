# Cloud Lab 7 Submission — API Gateway and DynamoDB

Copy this template to `cc-lab-YOUR_ID/lab7/README.md` in your own repository. Follow [the instructions](lab7-instruction.md). Put your screenshots in `lab7/images/` and your three scripts in `lab7/`.

- **Student name: soth Pichpanha
- **Student ID: e20221330
- **Learner Lab user name: sothpichpanha
- **Date completed: 23-12-2026

---

## 1. DynamoDB table

![Fruits table](images/01-dynamodb-table.png)

## 2. Table items

![Items in the Fruits table](images/02-dynamodb-items.png)

## 3. REST API resources

![API resources and methods](images/03-api-resources.png)

## 4. GET mapping template

![GET mapping template](images/04-get-mapping-template.png)

## 5. POST /fruit

![POST request](images/05-post-request.png)

## 6. GET /fruit/{name}

![GET request](images/06-get-request.png)

## 7. Stage and Invoke URL

![Stage v1](images/07-stage.png)

## Scripts

- [populate_table.py](populate_table.py)
- [get_fruit.py](get_fruit.py)
- [add_fruit.py](add_fruit.py)

---

## Answer

1. `Apple / Red` and `Apple / Green` are two separate items. Why does DynamoDB accept two items with the same `Name`?
   - DynamoDB identifies an item by the complete primary key, not just the partition key. `Name` is the partition key and `Color` is the sort key, so `Apple / Red` and `Apple / Green` have different primary keys and are separate items.
2. Your API's `GET` method sends a `POST` request to DynamoDB. Explain why.
   - The HTTP verb used by API Gateway and the DynamoDB API operation are different concepts. API Gateway receives an HTTP `GET`, but it uses an AWS service integration whose HTTP request to DynamoDB is an AWS API `POST` containing the `GetItem` action in its payload.
3. What does a mapping template do? Use your GET template as the example: where does each value come from?
   - A mapping template transforms API Gateway request data into the JSON format expected by DynamoDB. In the GET template, `TableName` is a fixed value (`"Fruits"`), `Name` comes from the API path parameter `$input.params('name')`, and `Color` comes from the query-string parameter `$input.params('color')`.
4. What happened when you called `GET /fruit/Apple` **without** the `color` parameter? Why?
   - The request could not identify a unique item because `Color` is the sort key and was not supplied. A key containing only `Name` is not the complete primary key, so the `GetItem` request could not match `Apple / Red` or `Apple / Green`.
5. This API has no server and no Lambda function. Name one advantage and one limit of integrating API Gateway directly with DynamoDB.
   - **Advantage:** It reduces operational and infrastructure overhead because API Gateway sends requests directly to DynamoDB, so no EC2 server or Lambda function has to be deployed and maintained.
   - **Limit:** The integration is tightly coupled to DynamoDB request and response formats and provides limited custom validation or business logic compared with using Lambda.

## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] `FruitsAPI` deleted.
- [x] `Fruits` table deleted.x