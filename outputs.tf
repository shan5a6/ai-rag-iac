output "vpc_name" {
  value = module.vpc.myvpcname
}

output "subnet_id" {
  value = module.vpc.mysubnetid
}

output "security_group_id" {
  value = module.vpc.mysgid
}