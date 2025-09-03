terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source           = "./modules/vpc/8c6d6bd"
  myvpc_name       = "${var.project}-${var.environment}-vpc"
  myvpc_cidr       = var.vpc_cidr
  myigw_name       = "${var.project}-${var.environment}-igw"
  myroute_name     = "${var.project}-${var.environment}-route"
  mypubsubnet_name = "${var.project}-${var.environment}-pubsubnet"
  mypubsubnet_cidr = var.public_subnet_cidr
  mysecgroup_name  = "${var.project}-${var.environment}-secgroup"
}