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
  source           = "./modules/vpc"
  version          = "1.0.0"
  myvpc_name       = var.vpc_name
  myvpc_cidr       = var.vpc_cidr
  myigw_name       = "${var.vpc_name}-igw"
  myroute_name     = "${var.vpc_name}-route"
  mypubsubnet_name = "${var.vpc_name}-public-subnet"
  mypubsubnet_cidr = var.public_subnet_cidr
  myprivsubnet_name = "${var.vpc_name}-private-subnet"
  myprivsubnet_cidr = var.private_subnet_cidr
  mysecgroup_name  = "${var.vpc_name}-sg"
  tags             = var.tags
}

module "ec2" {
  source        = "./modules/ec2"
  version       = "1.0.0"
  myserver_name = "${var.vpc_name}-server"
  instance_type = var.instance_type
  vpcsgid       = module.vpc.mysgid
  subnetid      = module.vpc.mypubsubnetid
  keyname       = var.key_name
  tags          = var.tags
}