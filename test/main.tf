provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source               = "../"
  vpc_cidr             = "10.0.0.0/16"
  vpc_name             = "test-vpc"
  public_subnet_count  = 3
  private_subnet_count = 3
  ingress_ports        = [80, 443, 22]
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "security_group_id" {
  value = module.vpc.security_group_id
}
