resource "aws_db_instance" "postgres" {
  allocated_storage    = var.db_allocated_storage
  engine               = "postgres"
  
  instance_class       = var.db_instance_class
  db_name              = var.db_name
  username             = var.db_username
  password             = var.db_password
  
  multi_az             = false
  publicly_accessible  = false
  storage_type         = "gp3"

  vpc_security_group_ids = var.db_security_group_ids
  db_subnet_group_name   = var.db_subnet_group_name
  
  skip_final_snapshot = true
  
  tags = {
    Name = "${var.db_name}-rds"
  }
}