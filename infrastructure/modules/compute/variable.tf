variable "ec2_instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ec2_key_name" {
  description = "SSH key pair name for EC2 access"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID from network module"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID for EC2 deployment"
  type        = string
}

variable "mongo_uri" {
  description = "MongoDB connection URI (Atlas)"
  type        = string
}

variable "allowed_outbound_cidr" {
  description = "CIDR allowed for outbound traffic"
  type        = string
  default     = "0.0.0.0/0"
}

variable "vpc_name" {
  description = "Used for tagging resources"
  type        = string
}



variable "ec2_name" {
  description = "Name tag for EC2 instance"
  type        = string
}