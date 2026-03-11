# =========================================================
# Compute Module Outputs
# =========================================================
output "backend_ec2_id" {
  description = "ID of the backend EC2 instance"
  value       = module.compute.ec2_id
}

output "backend_ec2_public_ip" {
  description = "Public IP of the backend EC2 instance"
  value       = module.compute.ec2_public_ip
}

output "backend_ec2_sg_id" {
  description = "Security group attached to EC2 instance"
  value       = module.compute.ec2_security_group_id
}

# =========================================================
# ALB Module Outputs
# =========================================================
output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = module.alb.alb_arn
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.alb.alb_dns_name
}

output "target_group_arn" {
  description = "ARN of the ALB target group"
  value       = module.alb.target_group_arn
}

# =========================================================
# RDS Module Outputs
# =========================================================
output "rds_endpoint" {
  description = "Endpoint of the PostgreSQL RDS instance"
  value       = module.rds.rds_endpoint
}

output "rds_port" {
  description = "Port of the PostgreSQL RDS instance"
  value       = module.rds.rds_port
}

output "cloudwatch_log_group_name" {
  value = module.compute.cloudwatch_log_group_name
}