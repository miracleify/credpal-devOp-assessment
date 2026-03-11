# =========================================================
# Compute Module Outputs
# =========================================================

output "ec2_id" {
  description = "EC2 instance ID"
  value       = aws_instance.backend_ec2.id
}

output "ec2_public_ip" {
  description = "Public IP of EC2"
  value       = aws_instance.backend_ec2.public_ip
}

output "ec2_security_group_id" {
  description = "Security group attached to EC2"
  value       = aws_security_group.ec2_sg.id
}


output "cloudwatch_log_group_name" {
  value = aws_cloudwatch_log_group.app_logs.name
}