# =========================================================
# Provider
# =========================================================
provider "aws" {
  region = var.aws_region
}

# =========================================================
# Network Module
# =========================================================
module "network" {
  source       = "./modules/network"
  vpc_name     = var.vpc_name
  vpc_cidr     = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

# =========================================================
# Compute Module (EC2)
# =========================================================
module "compute" {
  source            = "./modules/compute"
  vpc_id            = module.network.vpc_id
  vpc_name          = var.vpc_name 
  public_subnet_id  = module.network.public_subnet_ids[0]
  ec2_instance_type = var.ec2_instance_type
  ec2_key_name      = var.ec2_key_name
  ec2_name          = var.ec2_name
  mongo_uri         = var.mongo_uri
}

# =========================================================
# ALB Module
# =========================================================
module "alb" {
  source             = "./modules/alb"
  vpc_id             = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  ec2_id             = module.compute.ec2_id
  alb_name           = "credpal-alb"
  target_group_name  = "credpal-tg"
  listener_port      = 80
}

# =========================================================
# RDS Module (PostgreSQL)
# =========================================================
module "rds" {
  source                  = "./modules/rds"
  db_name                 = var.db_name
  db_username             = var.db_username
  db_password             = var.db_password
  
  db_subnet_group_name    = module.network.db_subnet_group_name
  db_security_group_ids   = [module.compute.ec2_security_group_id]
}


# =========================================================
# ECR Module
# =========================================================
module "registry" {
  source       = "./modules/registry"
  ecr_repo_name = var.ecr_repo_name
}