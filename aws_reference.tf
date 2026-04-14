# This is a REFERENCE file for AWS resources, similar to the Azure setup we created.
# Do not run this unless you have AWS credentials configured.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# AWS Resource Organization
# Unlike Azure Resource Groups, AWS uses Tags and VPCs to organize resources.
# There isn't a direct "Resource Group" object required for every resource, but we verify logical grouping.

# VPC (Virtual Private Cloud) - Equivalent to Azure Virtual Network (VNet)
resource "aws_vpc" "demo_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "demo-vpc"
  }
}

# Subnet - Equivalent to Azure Subnet
resource "aws_subnet" "demo_subnet" {
  vpc_id     = aws_vpc.demo_vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "demo-subnet"
  }
}

# Security Group - Equivalent to Azure Network Security Group (NSG)
# Controls inbound and outbound traffic for instances
resource "aws_security_group" "demo_sg" {
  name        = "demo-sg"
  description = "Allow inbound SSH traffic"
  vpc_id      = aws_vpc.demo_vpc.id

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # All traffic
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance - Equivalent to Azure Virtual Machine (VM)
resource "aws_instance" "appserver" {
  # AMI (Amazon Machine Image) ID - This is region-specific (e.g., Ubuntu 22.04 in us-east-1)
  ami = "ami-0c7217cdde317cfec"

  # Instance Type - "t2.micro" is roughly equivalent to Azure "Standard_B1s"
  instance_type = "t2.micro"

  subnet_id                   = aws_subnet.demo_subnet.id
  vpc_security_group_ids      = [aws_security_group.demo_sg.id]
  associate_public_ip_address = true # Semantic equivalent to attaching a Public IP in Azure

  tags = {
    Name = "appserver-vm"
  }
}

# IAM User - Equivalent to Azure AD User
# Used for access management within AWS
resource "aws_iam_user" "devops-user1" {
  name = "devops-user1"
}

resource "aws_iam_user" "devops-user2" {
  name = "devops-user2"
}

# Note: Access keys or login profiles would be separate resources for these users
