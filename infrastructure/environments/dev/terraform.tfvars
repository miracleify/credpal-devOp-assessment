aws_region            = "us-east-1"
vpc_name              = "credpal-vpc"
vpc_cidr              = "10.0.0.0/16"
public_subnets        = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets       = ["10.0.3.0/24", "10.0.4.0/24"]
ec2_instance_type     = "t3.small"
ec2_key_name          = ""  # no secrets allowed i just want to show my full infrastructure
ecr_repo_name         = "credpal-app-repo"
mongo_uri             = ""
ec2_name              = "credpal-app-dev"
db_username           = "postgres"
db_password           = "" #no secrets allowed i just want to show my full infrastructure
db_name               = "credpal_db"
db_allocated_storage  = 20
db_instance_class     = "db.t3.micro"

db_identifier         = "credpal-dev-db"