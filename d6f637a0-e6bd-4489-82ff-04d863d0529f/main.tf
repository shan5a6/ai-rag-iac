terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source            = "./modules/vpc/8c6d6bd"
  myvpc_name        = "${var.project}-${var.env}-vpc"
  myvpc_cidr        = var.vpc_cidr
  myigw_name        = "${var.project}-${var.env}-igw"
  myroute_name      = "${var.project}-${var.env}-route"
  mypubsubnet_name  = "${var.project}-${var.env}-pubsubnet"
  mypubsubnet_cidr  = var.subnet_cidr
  mysecgroup_name   = "${var.project}-${var.env}-secgroup"
}