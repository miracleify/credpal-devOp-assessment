# =========================================================
# Root variables.tf
# =========================================================

# AWS / Networking
variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "public_subnets" {
  description = "List of public subnets"
  type        = list(string)
}

variable "private_subnets" {
  description = "List of private subnets"
  type        = list(string)
}

# EC2 / Compute
variable "ec2_instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ec2_key_name" {
  description = "Key pair name for EC2"
  type        = string
}

variable "ec2_name" {
  description = "Name tag for EC2 instance"
  type        = string
}

variable "mongo_uri" {
  description = "MongoDB URI (optional)"
  type        = string
  default     = ""
}

# ECR / Registry
variable "ecr_repo_name" {
  description = "Name of the ECR repository"
  type        = string
}

# RDS / PostgreSQL
variable "db_engine_version" {
  description = "PostgreSQL engine version"
  type        = string
  default     = "14"
}

variable "db_username" {
  description = "PostgreSQL master username"
  type        = string
}

variable "db_password" {
  description = "PostgreSQL master password"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_parameter_group_name" {
  description = "RDS parameter group name"
  type        = string
  default     = "default.postgres14"
}