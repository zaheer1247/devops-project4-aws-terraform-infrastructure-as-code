# 🚀 AWS Infrastructure as Code with Terraform

<div align="center">

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-FF9900?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Infrastructure](https://img.shields.io/badge/Infrastructure-As--Code-00D4AA?style=for-the-badge)

**Deploy a complete AWS infrastructure with VPC, EC2, Load Balancer, and S3 state management using Terraform**

[![AWS Region](https://img.shields.io/badge/AWS%20Region-ap--south--1-orange)](https://aws.amazon.com/)

</div>

---

## 📋 Table of Contents

- [🏗️ Architecture Overview](#️-architecture-overview)
- [✨ Features](#-features)
- [📋 Prerequisites](#-prerequisites)
- [⚡ Quick Start](#-quick-start)
- [🚀 Deployment](#-deployment)
- [📊 Outputs](#-outputs)
- [🧹 Cleanup](#-cleanup)
- [🔧 Configuration](#-configuration)
- [❓ Troubleshooting](#-troubleshooting)
- [📚 Best Practices](#-best-practices)

---

## 🏗️ Architecture Overview

This Terraform configuration deploys a complete AWS infrastructure with the following components:

![Visual Architecture Diagram](./images/architecure_diagram.png)


### 🏛️ Infrastructure Components

| Component | Type | Description |
|-----------|------|-------------|
| 🌐 **VPC** | Network | Virtual Private Cloud with DNS support |
| 🚪 **Internet Gateway** | Network | Provides internet access to VPC |
| 🏠 **Public Subnets** | Network | 2 subnets across different AZs |
| 🖥️ **EC2 Instance** | Compute | Amazon Linux 2023 with Nginx |
| ⚖️ **Application Load Balancer** | Load Balancer | Distributes HTTP traffic |
| 🛡️ **Security Groups** | Security | Firewall rules for ALB and EC2 |
| 🗄️ **S3 Bucket** | Storage | Remote Terraform state management |

---

## ✨ Features

- 🔒 **Restricted Access**: Security groups limit HTTP to the ALB and SSH to a single CIDR you supply (`ssh_cidr`); the config refuses `0.0.0.0/0` for SSH
- ⚖️ **Load Balancer Spans 2 AZs**: The ALB is deployed across two Availability Zones, but this demo runs **one** EC2 instance, so it is **not** highly available. An instance or AZ failure takes the app down
- 📦 **Infrastructure as Code**: Complete infrastructure defined in Terraform
- 🔄 **State Management**: Remote state storage in S3 with encryption
- 🩺 **Health Checks**: The target group checks `/` on port 80 (no logging or monitoring is configured)
- 🏷️ **Tagged Resources**: All resources properly tagged for management

---

## 📋 Prerequisites

Before you begin, ensure you have the following installed and configured:

### 🛠️ Required Tools

| Tool | Version | Installation |
|------|---------|--------------|
| 🐍 **Terraform** | ≥ 1.0 | [Install Terraform](https://developer.hashicorp.com/terraform/install) |
| ☁️ **AWS CLI** | ≥ 2.0 | [Install Guide](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) |
| 📦 **Git** | Latest | [Download](https://git-scm.com/downloads) |

### 🔑 AWS Requirements

- ✅ AWS Account with appropriate permissions
- ✅ AWS CLI configured with credentials
- ✅ S3 bucket for Terraform state (will be created if needed)
- ✅ Permissions for VPC, EC2, ALB, and S3 resources
---

### 🗄️ S3 bucket creation
``` bash
# Use below command to create the bucket "my-terraform-states-management-kiki-usprod"
aws s3api create-bucket \
    --bucket my-terraform-states-management-kiki-usprod \
    --region ap-south-1 \
    --create-bucket-configuration LocationConstraint=ap-south-1
```
![S3 bucket creation](./images/aws_console/s3_bucket_creation.jpg)

<br>

``` bash
# Use below command to check the newly created S3 bucket
aws s3 ls
```
![S3 bucket list contents](./images/aws_console/s3_bucket_list_contents.jpg)

<br>

``` bash
# Use below command to enable the versioning of the bucket "my-terraform-states-management-kiki-usprod"
aws s3api put-bucket-versioning \
    --bucket my-terraform-states-management-kiki-usprod \
    --versioning-configuration Status=Enabled
```
![S3 bucket versioning](./images/aws_console/s3_bucket_versioning.jpg)

<br>

``` bash
# Use below command to check the Bucket versioning of our newly create S3 bucket
aws s3api get-bucket-versioning --bucket my-terraform-states-management-kiki-usprod

# Note:
# This bucket name need to be mentioned in the backend block of the terraform code.
```
![S3 bucket versioning get details](./images/aws_console/s3_bucket_versioning_get_details.jpg)

### 📸 Verification

``` bash
# Check terraform version
terraform --version
```
![Check AWS CLI and Terraform Installation](./images/setup/terraform_version_check.jpg)

---

``` bash
# Check AWS cli version
aws --version
```
![Check AWS CLI and Terraform Installation](./images/setup/aws_cli_version_check.jpg)

---

``` bash
# Check AWS cli is configured correctly
aws sts get-caller-identity
```
![Check AWS CLI and Terraform Installation](./images/setup/aws_credentials_test.jpg)

---

## ⚡ Quick Start

### 1️⃣ Clone the Repository

```bash
git clone <GIT URL>
cd devops-project4-aws-terraform-infrastructure-as-code
```

### 2️⃣ Configure AWS Credentials

```bash
# Option 1: Use AWS CLI configure
aws configure

# Option 2: Use environment variables
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="ap-south-1"
```

### 3️⃣ Initialize and Deploy

```bash
# Initialize Terraform
terraform init

# Review the deployment plan
terraform plan

# Deploy the infrastructure
terraform apply
```

### 4️⃣ Access Your Application

After deployment, you'll get the Application Load Balancer (ALB) DNS name. Access your application at:
```
http://<alb-dns-name>
```
---

## 🚀 Deployment

### 📋 Step-by-Step Deployment

#### 1️⃣ **Initialize Terraform**

```bash
terraform init
```

This will:
- Download the AWS provider
- Configure the S3 backend for state management
- Initialize the working directory

![terraform init](./images/terraform/terraform_init_success.jpg)

#### 2️⃣ **Review the Plan**

```bash
terraform plan
```

Review the resources that will be created:
- 1 VPC with DNS support
- 1 Internet Gateway
- 2 Public Subnets (multi-AZ)
- 2 Security Groups
- 1 EC2 Instance with Nginx
- 1 Application Load Balancer
- 1 Target Group
- 1 Load Balancer Listener

<br>

![terraform plan](./images/terraform/terraform_plan_output_A.jpg)

<br>

![terraform plan](./images/terraform/terraform_plan_output_B.jpg)


#### 3️⃣ **Deploy Infrastructure**

```bash
terraform apply
```

<br>

![terraform apply](./images/terraform/terraform_apply.jpg)

<br>

Type `yes` when prompted to confirm the deployment.

![terraform apply](./images/terraform/terraform_apply_approval.jpg)

<br>

![terraform apply](./images/terraform/terraform_apply_infra_creation.jpg)

<br>

#### 4️⃣ **Verify Deployment**

```bash
# Check the status
terraform show
```
![terraform show](./images/terraform/terraform_show.jpg)

![terraform show](./images/terraform/terraform_show_last_line.jpg)

### 🎯 Expected Deployment Time

- **Initialization**: ~30 seconds
- **Planning**: ~10 seconds  
- **Deployment**: ~3-5 minutes
- **Total**: ~5-6 minutes

---

## 📊 Outputs

After successful deployment, Terraform will output:

| Output | Description | Example |
|--------|-------------|---------|
| `vpc_name` | VPC resource name | `tf-iac-demo-vpc` |
| `internet_gateway_name` | IGW resource name | `tf-iac-demo-igw` |
| `subnet_public1_name` | Public subnet 1 name | `tf-iac-demo-public-1` |
| `subnet_public2_name` | Public subnet 2 name | `tf-iac-demo-public-2` |
| `alb_name` | Load balancer name | `tf-iac-demo-alb` |
| `alb_dns_name` | **ALB DNS endpoint** | `tf-iac-demo-alb-1234567890.ap-south-1.elb.amazonaws.com` |
| `alb_target_group_name` | Target group name | `tf-iac-demo-tg` |
| `ec2_instance_name` | EC2 instance name | `tf-iac-demo-web` |
| `ec2_instance_public_ip` | EC2 public IP | `13.126.123.456` |

### 🌐 Access Your Application

Use the `alb_dns_name` output to access your application:

```bash
# Get the ALB DNS name and other details
terraform output 
```
![terraform output](./images/terraform/terraform_output_command.jpg)

```bash
# Check the application via CLI
curl http://$(terraform output -raw alb_dns_name)
```
![Output CLI](./images/application/output_cli.jpg)

```bash
# Check the load balancer's health, status code, response headers, without downloading the full page content
curl -I http://$(terraform output -raw alb_dns_name)
```
![check the load balancer's health](./images/application/output_cli_with_information.jpg)

---

### ☁️ AWS Resources Created

### VPC created
![VPC Created](./images/aws_console/vpc_created.jpg)

### EC2 Instance Running
![EC2 Instance Running](./images/aws_console/ec2_instance_running.jpg)

### Load Balancer
![Load Balancer](./images/aws_console/alb_created.jpg)

### Internet Gateway
![Internet Gateway](./images/aws_console/internet_gateway_created.jpg)

### S3 Bucket
![S3 Bucket](./images/aws_console/s3_bucket.jpg)

### S3 Bucket State file versioning
![S3 Bucket](./images/aws_console/s3_bucket_state_file_versioning.jpg)

### Security Groups
![Security Groups](./images/aws_console/security_groups_created.jpg)

### Subnets
![Subnets](./images/aws_console/subnets_created.jpg)

---

## 🧹 Cleanup

To destroy all resources and avoid AWS charges:

```bash
# Review what will be destroyed
terraform plan -destroy
```
![Destroy plan](./images/terraform/terraform_destroy_plan.jpg)

```bash
# Destroy all resources
terraform destroy
```
### Type `yes` when prompted to confirm destruction.
![Destroy approval](./images/terraform/terraform_destroy_plan_approval.jpg)

### ✅ All resources destroyed
![Destroy output](./images/terraform/terraform_destroy_complete.jpg)

### ⚠️ Important Notes

- **Data Loss**: This will permanently delete all resources
- **Cost**: Ensure you're not running unnecessary resources
- **Dependencies**: Some resources may take time to delete due to dependencies

---

## 🔧 Configuration

### 📝 Variables

You can customize the deployment by modifying `variables.tf` or using `.tfvars` files:

| Variable | Default | Description |
|----------|---------|-------------|
| `project` | `tf-iac-demo` | Project name prefix for resources |
| `region` | `ap-south-1` | AWS region for deployment |
| `vpc_cidr` | `10.0.0.0/16` | VPC CIDR block |
| `pub1_cidr` | `10.0.1.0/24` | Public subnet 1 CIDR |
| `pub2_cidr` | `10.0.2.0/24` | Public subnet 2 CIDR |
| `ssh_cidr` | *none (required)* | CIDR allowed to SSH. Set it to your own IP as `x.x.x.x/32`. `0.0.0.0/0` is rejected |
| `key_name` | `pemkey` | Existing EC2 key pair name in the selected region |

### 🎛️ Custom Configuration Example

Create a `terraform.tfvars` file. `ssh_cidr` is required, so set it to your public IP (`curl -s ifconfig.me`):

```hcl
project = "my-awesome-project"
region = "us-east-1"
vpc_cidr = "172.16.0.0/16"
pub1_cidr = "172.16.1.0/24"
pub2_cidr = "172.16.2.0/24"
ssh_cidr = "203.0.113.10/32"   # replace with your own public IP
```

### 🔧 Backend Configuration

The S3 backend is configured in `backend.tf`:

```hcl
terraform {
  backend "s3" {
    bucket = "my-terraform-states-management-kiki-usprod"
    key    = "envs/dev/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
  }
}
```

**Update the bucket name** in `backend.tf` to match your S3 bucket.

---

## ❓ Troubleshooting

### 🚨 Common Issues

#### 1️⃣ **AWS Credentials Not Found**

```bash
# Error: No AWS credentials found
# Solution: Configure AWS CLI
aws configure
```

#### 2️⃣ **S3 Bucket Access Denied**

```bash
# Error: Access Denied to S3 bucket
# Solution: Ensure bucket exists and you have permissions
aws s3 ls s3://your-terraform-state-bucket
```

#### 3️⃣ **Region Mismatch**

```bash
# Error: Region doesn't match
# Solution: Update region in variables.tf or backend.tf
```

#### 4️⃣ **Resource Already Exists**

```bash
# Error: Resource already exists
# Solution: Import existing resource or use different names
terraform import aws_vpc.main vpc-xxxxxxxxx
```

### 🔍 Debugging Commands

```bash
# Enable detailed logging
export TF_LOG=DEBUG
terraform apply

# Check Terraform version
terraform version

# Validate configuration
terraform validate

# Format configuration files
terraform fmt
```

### 📞 Getting Help

- 📖 [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- 🆘 [Terraform Troubleshooting Guide](https://www.terraform.io/docs/cli/commands/plan.html)
- 💬 [AWS Support](https://aws.amazon.com/support/)

---

## 📚 Best Practices

### 🔒 Security

- ✅ Use IAM roles with least privilege
- ✅ Enable S3 bucket encryption
- ✅ Use security groups with minimal required access
- ✅ Regularly rotate AWS access keys

### 🏗️ Infrastructure

- ✅ Use meaningful resource names and tags
- ✅ Implement proper state management
- ✅ Use modules for reusable components
- ✅ Version control all Terraform files

### 💰 Cost Optimization

- ✅ Use appropriate instance types
- ✅ Implement auto-scaling for variable workloads
- ✅ Monitor resource usage and costs
- ✅ Clean up unused resources regularly

### 🔄 CI/CD Integration

- ✅ Use remote state management
- ✅ Implement proper branching strategies
- ✅ Use Terraform Cloud or similar for team collaboration
- ✅ Implement automated testing and validation

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

<div align="center">

**⭐ Star this repository if you found it helpful!**

Made with ❤️ using Terraform and AWS

</div>