# Terraform AWS Infrastructure

Infrastructure as Code project provisioning a complete AWS environment using Terraform. Includes VPC networking, EC2 compute, security groups, and S3 remote state with DynamoDB locking.

---

## Architecture
```
┌─────────────────────────────────────────────┐
│               terraform-demo-vpc             │
│               10.0.0.0/16                    │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │       terraform-demo-subnet           │   │
│  │       10.0.1.0/24  |  eu-west-1a     │   │
│  │                                      │   │
│  │   ┌─────────────────────────────┐    │   │
│  │   │     terraform-demo-ec2      │    │   │
│  │   │     t3.micro  |  port 22    │    │   │
│  │   │     Amazon Linux 2023       │    │   │
│  │   └─────────────────────────────┘    │   │
│  └──────────────────────────────────────┘   │
│                    │                         │
│           terraform-demo-rt                  │
│           0.0.0.0/0 to IGW                  │
│                    │                         │
│           terraform-demo-igw                 │
└────────────────────┼────────────────────────┘
                     │
                 Internet
```

---

## Resources Provisioned

| Resource | Name | Details |
|---|---|---|
| VPC | terraform-demo-vpc | 10.0.0.0/16 |
| Subnet | terraform-demo-subnet | 10.0.1.0/24, eu-west-1a |
| Internet Gateway | terraform-demo-igw | Attached to VPC |
| Route Table | terraform-demo-rt | 0.0.0.0/0 to IGW |
| Security Group | terraform-demo-sg | SSH (22) + HTTP (80) inbound |
| EC2 Instance | terraform-demo-ec2 | t3.micro, Amazon Linux 2023 |
| S3 Bucket | venkaiah-terraform-state-2026 | Remote state storage |
| DynamoDB Table | terraform-state-lock | State locking |

---

## Remote State

Terraform state is stored remotely in S3 with DynamoDB locking, the standard production pattern for team environments.
```hcl
terraform {
  backend "s3" {
    bucket         = "venkaiah-terraform-state-2026"
    key            = "terraform-aws-infrastructure/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}
```

---

## Project Structure
```
terraform-aws-infrastructure/
├── main.tf              # All 7 AWS resources
├── variables.tf         # Input variables
├── outputs.tf           # instance_id, public_ip, vpc_id
├── backend.tf           # S3 remote state configuration
├── .gitignore           # Excludes .terraform/ and state files
└── bootstrap/
    └── main.tf          # Creates S3 bucket and DynamoDB table
```

---

## Prerequisites

- Terraform v1.0+
- AWS CLI configured with aws configure
- AWS account with EC2, VPC, S3, DynamoDB permissions

---

## Usage

**1. Bootstrap remote state infrastructure**
```bash
cd bootstrap
terraform init
terraform apply
```

**2. Initialise with remote backend**
```bash
cd ..
terraform init
```

**3. Preview changes**
```bash
terraform plan
```

**4. Deploy**
```bash
terraform apply
```

**5. Destroy when done**
```bash
terraform destroy
```

---

## Variables

| Variable | Default | Description |
|---|---|---|
| aws_region | eu-west-1 | AWS region |
| instance_type | t3.micro | EC2 instance type |
| ami_id | Amazon Linux 2023 | AMI ID for eu-west-1 |
| vpc_cidr | 10.0.0.0/16 | VPC CIDR block |
| subnet_cidr | 10.0.1.0/24 | Subnet CIDR block |

---

## Outputs

| Output | Description |
|---|---|
| instance_id | EC2 instance ID |
| instance_public_ip | Public IP address |
| vpc_id | VPC ID |

---

## Skills Demonstrated

- Terraform IaC: full init, plan, apply, destroy lifecycle
- S3 remote state with versioning and encryption
- DynamoDB state locking to prevent concurrent apply conflicts
- Bootstrap pattern to avoid circular backend dependency
- AWS VPC networking: subnet, IGW, route table, associations
- Security group rules defined in code
- Cost management: resources destroyed immediately after verification

---

## Author

**Venkaiah Malli**
AWS Certified Security Specialty | Solutions Architect | Cloud Practitioner
Dublin, Ireland
[github.com/venkaiahmalli96](https://github.com/venkaiahmalli96)
