# Kata Cloud Platform

A serverless API platform that turns Python katas into cloud microservices, fully deployed and tested locally using LocalStack and Terraform.
Includes CI/CD, automated API tests, and a simulated AWS environment with no No AWS account is required nor cloud costs.

🔎 Overall Project Summary

This project demonstrates how simple Python katas can be transformed into a production-style, cloud-native platform using modern engineering practices.

Instead of running scripts locally, each kata is exposed as a serverless API endpoint, deployed via Infrastructure as Code (Terraform) and executed in a fully AWS-compatible environment (LocalStack) — all running locally.

The project simulates a real enterprise cloud workflow:

Design → Provision → Deploy → Test → Validate

Without requiring access to real cloud infrastructure or an AWS account

---

🎯 Project Reach & Scope

This project intentionally goes beyond algorithm correctness.

```bash
| Layer          | Demonstrated Capability           |
| -------------- | --------------------------------- |
| Application    | Python business logic             |
| Platform       | Serverless microservices          |
| Infrastructure | Terraform (IaC)                   |
| Cloud          | AWS Lambda, API Gateway, DynamoDB |
| Testing        | API-level integration tests       |
| DevOps         | CI/CD with GitHub Actions         |
| Architecture   | Stateless + stateful services     |
```

---

🧭 End-to-End Flow

1. Python katas are written as pure logic

2. Each kata is wrapped in a Lambda handler as AWS Lambda (and LocalStack) expects deployment artifacts, not raw source code.

3. Lambdas are packaged and deployed via Terraform

4. API Gateway exposes them as REST endpoints

5. DynamoDB stores state where persistence is required

6. LocalStack simulates AWS services locally

7. Automated tests validate the entire stack

8. CI/CD repeats the process on every code change

---

## 🏗 Architecture Diagram

```lua
             +----------------------+
             |    Developer Laptop  |
             |  (GitHub + Python)  |
             +----------------------+
                       |
                       | Push code / Terraform
                       v
             +----------------------+
             |  GitHub Actions CI   |
             |  - Terraform Apply   |
             |  - API Integration   |
             |    Tests (Pytest)   |
             +----------------------+
                       |
                       v
             +----------------------+
             |      LocalStack      |
             |  (AWS Simulation)   |
             +----------------------+
   +--------------------+--------------------+
   |                    |                    |
   v                    v                    v

+---------------+ +----------------+ +----------------+
| Lambda | | API Gateway | | DynamoDB |
| Functions | | (REST endpoints)| | (Dictionary) |
| - dictionary | | /dictionary | | |
| - total | | /total | | |
| - nth-char | | /nth-char | | |
+---------------+ +----------------+ +----------------+
| ^
| |
+----------------------------------------+
(Dictionary Lambda reads/writes)

```

---

## 📂 Project Structure

.
├── lambdas/
├── terraform/
├── localstack/
├── tests/
├── .github/workflows/
└── README.md

---

## 📝 Katas

1. **Dictionary Class**
   Store and retrieve words + definitions in DynamoDB.
   Endpoint: `POST/GET /dictionary`

2. **How Much Will You Spend?**
   Calculate total cost of items with tax.
   Endpoint: `POST /total`

3. **Construct Word from Letters**
   Build a word from nth letters of an array of words.
   Endpoint: `POST /nth-char`

---

## ⚡ Prerequisites

- Docker
- Python 3.9+
- Terraform 1.x
- pip (`pytest`, `requests`)
- GitHub account (for CI/CD)

---

## 🏁 Run Locally

### Step 0 - Dummy AWS Credentials

export AWSACCESSKEYID=test
export AWSSECRETACCESSKEY=test
export AWSDEFAULTREGION=us-east-1

### 1. Start LocalStack

```bash
cd localstack
docker-compose up -d
```

### 2. Health Check

```bash
curl http://localhost:4566/_localstack/health
```

---

1. Deploy Infrastructure with Terraform

```bash
cd terraform
terraform init
terraform apply -auto-approve
```

Get API ID:

```bash
terraform output api_id
```

then: 

```bash
export API_ID="<paste_api_id_here>"
```

OR powershell

```powershell
$env:API_ID="<paste_api_id_here>"
```

1. Call APIs

```bash
BASE=http://localhost:4566/restapis/$API_ID/dev/_user_request_

# Dictionary
curl -X POST $BASE/dictionary -H "Content-Type: application/json" -d '{"word":"Apple","definition":"A fruit"}'
curl "$BASE/dictionary?word=Apple"

# Total
curl -X POST $BASE/total -H "Content-Type: application/json" -d '{"costs":{"socks":5,"shoes":60},"items":["socks","shoes"],"tax":0.09}'

# Nth Char
curl -X POST $BASE/nth-char -H "Content-Type: application/json" -d '{"words":["yoda","best","has"]}'

```

1. Run Automated Tests

```bash
pip install -r requirements.txt; cd tests
```

```bash
export API_ID="<paste_api_id_here>"
```

OR powershell

```powershell
$env:API_ID="<paste_api_id_here>"
```

```python
python -m pytest tests/
```

Expected output:

```bash
4 passed
```
