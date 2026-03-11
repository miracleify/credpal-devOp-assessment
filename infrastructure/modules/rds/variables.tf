

variable "db_username" {
  description = "Database master username"
  type        = string
}

variable "db_password" {
  description = "Database master password"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
}



variable "db_security_group_ids" {
  description = "List of security group IDs"
  type        = list(string)
}

variable "db_subnet_group_name" {
  description = "RDS subnet group name"
  type        = string
}


variable "db_allocated_storage" {
  description = "The allocated storage (GB) for the RDS instance"
  type        = number
  default     = 20  # optional default
}

variable "db_instance_class" {
  description = "The instance class for the RDS instance"
  type        = string
  default     = "db.t3.micro"  # good for free-tier accounts
}