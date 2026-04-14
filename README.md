# Terraform Infrastructure Demo

This repository contains Terraform configurations for provisioning basic cloud infrastructure and user identities. 

It provides code to deploy:
1. **Azure Infrastructure**: Primary configuration (`main.tf`, `variables.tf`, `outputs.tf`) that creates an Azure Resource Group, Virtual Network, Subnet, Public IP, Network Interface, and an Ubuntu 22.04 Linux Virtual Machine. It also provisions dummy Azure Active Directory Users (`devops-user1` and `devops-user2`).
2. **AWS Reference Architecture**: An equivalent reference implementation (`aws_reference.tf`) provided for mapping the Azure components to parallel AWS resources like VPC, Subnets, Security Groups, EC2 instances, and IAM users.

## Usage

Fill in your respective Azure subscription or AWS configuration variables.

```bash
terraform init
terraform plan
terraform apply
```
