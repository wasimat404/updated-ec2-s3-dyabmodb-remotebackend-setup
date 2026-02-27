# 🚀 Terraform AWS EC2 with Remote Backend (Free Tier Safe)

This project demonstrates provisioning an Amazon EC2 instance using **Terraform** with a **production-style remote backend configuration**.

It uses:

- 🪣 Amazon S3 for remote state storage
- 🔒 DynamoDB for state locking
- 🖥 EC2 (Free Tier eligible)
- 🔐 Server-side encryption
- 📦 Clean Terraform project structure

This setup reflects real-world Infrastructure as Code (IaC) practices.

---

## 🏗 Architecture Overview

Terraform →  
Stores state in **S3 (versioned & encrypted)** →  
Uses **DynamoDB table for locking** →  
Provisions **Free Tier EC2 instance**

All infrastructure is deployed in:

```
us-west-2
```

---

## 📂 Project Structure

```
terraform-ec2-practice/
│
├── bootstrap/
│   └── main.tf              # Creates S3 backend + DynamoDB locking
│
├── infra/
│   ├── backend.tf           # Remote backend configuration
│   └── main.tf              # EC2 infrastructure
│
├── .gitignore
└── README.md
```

---

## 🛠 Technologies Used

- Terraform
- AWS EC2
- Amazon S3 (Remote State)
- DynamoDB (State Locking)
- AWS CLI
- Git & GitHub

---

## 🔹 Bootstrap Phase (Backend Setup)

The `bootstrap/` folder provisions:

- S3 bucket (with versioning enabled)
- Server-side encryption (AES256)
- DynamoDB table for state locking

Run:

```
cd bootstrap
terraform init
terraform plan
terraform apply
```

---

## 🔹 Infrastructure Phase (Remote Backend)

The `infra/` folder:

- Connects to the S3 remote backend
- Uses DynamoDB for state locking
- Provisions a Free Tier EC2 instance

Run:

```
cd infra
terraform init
terraform plan
terraform apply
```

---

## 🔒 Security Best Practices

- ❌ No public IPs stored in Git
- ❌ No `terraform.tfstate` committed
- ❌ No AWS credentials in repository
- ✅ Remote state stored securely in S3
- ✅ State locking enabled
- ✅ Encryption enabled

---

## 💰 Free Tier Safe

This project uses:

- `t3.micro` (Free Tier eligible in supported regions)
- Minimal S3 storage (state file only)
- DynamoDB with `PAY_PER_REQUEST`

Always run:

```
terraform destroy
```

after testing to avoid unexpected charges.

---

## 🎯 What This Project Demonstrates

- Infrastructure as Code (IaC)
- Remote backend configuration
- State locking mechanism
- Production-style Terraform structure
- Free Tier resource management
- Clean Git workflow

---

## 🙏 Special Thanks

Special thanks to **@iam-veeramalla** for foundational Terraform learning resources and guidance that inspired this implementation.

This repository represents my hands-on implementation and structured adaptation for real-world practice.

---

## 👨‍💻 Author

Wasim Akram  
DevOps Practice & Infrastructure Automation

---

🔥 This project reflects practical mid-level Terraform usage with remote state management and cloud infrastructure provisioning.
