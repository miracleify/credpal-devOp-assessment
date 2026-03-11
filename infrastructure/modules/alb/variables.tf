# =========================================================
# ALB Module Variables
# =========================================================
variable "vpc_id" {
  description = "VPC ID where ALB will be deployed"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for ALB"
  type        = list(string)
}

variable "ec2_id" {
  description = "EC2 instance ID to register with the target group"
  type        = string
}

variable "alb_name" {
  description = "Name of the Application Load Balancer"
  type        = string
  default     = "credpal-alb"
}

variable "target_group_name" {
  description = "Name of the Target Group"
  type        = string
  default     = "credpal-tg"
}

variable "listener_port" {
  description = "Port ALB listens on"
  type        = number
  default     = 80
}