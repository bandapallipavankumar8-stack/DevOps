# Nginx EC2 deployment (Mumbai)

This Terraform configuration creates a VPC in `ap-south-1`, a public subnet, an Internet Gateway, a public EC2 instance, and Nginx.

## Prerequisites

- Terraform 1.6 or later
- AWS CLI authenticated to the AWS account you intend to use
- IAM rights to create VPC, EC2, IAM role/instance profile, and Systems Manager resources

## Deploy

Authenticate without placing credentials in this repository, for example:

```powershell
aws configure
aws sts get-caller-identity
```

Then create the infrastructure:

```powershell
terraform init
terraform plan -out main.tfplan
terraform apply main.tfplan
```

Terraform prints `website_url`. Open it in a browser after the instance bootstraps (usually a few minutes).

## Access and deploy the app

SSH is disabled by default. Use **AWS Systems Manager > Session Manager** to access the server. To enable SSH, create a local `terraform.tfvars` file (which is ignored by Git):

```hcl
key_pair_name    = "your-existing-key-pair"
ssh_allowed_cidr = "your-public-ip/32"
```

For a static website, replace the default files:

```bash
sudo rm -rf /usr/share/nginx/html/*
sudo cp -r /path/to/your/app/. /usr/share/nginx/html/
sudo systemctl reload nginx
```

When finished, remove billable resources:

```powershell
terraform destroy
```
