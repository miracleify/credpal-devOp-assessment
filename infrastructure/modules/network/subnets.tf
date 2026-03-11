data "aws_availability_zones" "available" {}

resource "aws_subnet" "public" {
  count                   = length(var.public_subnets)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnets[count.index]
  map_public_ip_on_launch = true
  availability_zone       = element(data.aws_availability_zones.available.names, count.index)

  tags = { Name = "${var.vpc_name}-public-subnet-${count.index + 1}" }
}

resource "aws_subnet" "private" {
  count             = length(var.private_subnets)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnets[count.index]
  availability_zone = element(data.aws_availability_zones.available.names, count.index)

  tags = { Name = "${var.vpc_name}-private-subnet-${count.index + 1}" }
}


# =========================================================
# RDS Subnet Group (uses private subnets)
# =========================================================

resource "aws_db_subnet_group" "rds_subnet_group" {
  name = "${var.vpc_name}-rds-subnet-group"

  subnet_ids = [
    aws_subnet.private[0].id,
    aws_subnet.private[1].id
  ]

  tags = {
    Name = "${var.vpc_name}-rds-subnet-group"
  }
}