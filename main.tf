provider "aws" {
  region = var.aws_region
}

locals {
  project_name = "comp"
  common_tags = {
    Name = "${local.project_name}-${var.environment}"
    Environment = var.environment
    Project = local.project_name
    ManagedBy = "terraform"
  }
}

# VPCモジュール
module "vpc" {
  source = "./modules/vpc"
  
  vpc_cidr = var.vpc_cidr
  azs      = var.availability_zones
  tags     = local.common_tags
}

# セキュリティグループモジュール
module "security_groups" {
  source = "./modules/security_groups"
  
  vpc_id = module.vpc.vpc_id
  tags   = local.common_tags
}

# ドメインモジュール（Route53 + ACM）
module "domain" {
  source = "./modules/domain"
  
  domain_name = var.domain_name
  tags        = local.common_tags
}

# ALBモジュール
module "alb" {
  source = "./modules/alb"
  
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  security_group_id  = module.security_groups.alb_security_group_id
  certificate_arn    = module.domain.certificate_arn
  tags              = local.common_tags
}

# EC2モジュール
module "ec2" {
  source = "./modules/ec2"
  
  vpc_id            = module.vpc.vpc_id
  subnet_id         = module.vpc.public_subnet_ids[0] # az-a
  security_group_id = module.security_groups.ec2_security_group_id
  ami_id            = var.ec2_ami_id
  target_group_arn  = module.alb.target_group_arn
  tags              = local.common_tags
}

# S3モジュール
module "s3" {
  source = "./modules/s3"
  
  bucket_name = "${local.project_name}-${var.environment}-bucket"
  tags        = local.common_tags
}
