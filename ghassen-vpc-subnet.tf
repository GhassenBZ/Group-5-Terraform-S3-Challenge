terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "cim-j-d-groupe-5"
    key          = "terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
  #we added use_lockfile to insure that only one apply
  #can happen at a time since it's a shared state file in s3
}

variable "aws_region" {
  description = "AWS region used for the group deployment."
  type        = string
  default     = "us-east-1"
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "group5-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "group5-public-subnet"
  }
}
