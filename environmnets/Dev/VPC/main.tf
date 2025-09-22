locals {
  common_tags = {
    Environment = "dev"
    Project     = "example"
    ManagedBy   = "Terraform"
  }
}

module "primary_vpc" {
  source = "../../../terraform-aws-modules/aws-vpc"

  environment              = "dev"
  project_name            = "primary"
  vpc_cidr                = "10.0.0.0/16"
  enable_dns_hostnames    = true
  enable_dns_support      = true
  
  common_tags = local.common_tags
}

module "primary_subnets" {
  source = "../../../terraform-aws-modules/aws-subnet"

  vpc_id           = module.primary_vpc.vpc_id
  environment      = "dev"
  project_name     = "primary"
  
  public_subnets   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets  = ["10.0.11.0/24", "10.0.12.0/24"]
  
  common_tags = local.common_tags
}