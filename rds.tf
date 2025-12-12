resource "aws_db_subnet_group" "db_subnets" {
  name       = "${var.project_name}-db-subnet-group"
  subnet_ids = [for subnet in aws_subnet.private : subnet.id]

  tags = {
    Name = "${var.project_name}-db-subnet-group"
  }
}

resource "aws_db_instance" "db" {
  identifier = "${var.project_name}-db"

  engine               = var.db_engine          # "mysql"
  engine_version       = var.db_engine_version  # "8.0"
  instance_class       = var.db_instance_class
  allocated_storage    = 20
  max_allocated_storage = 100

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password   # <--- use your custom password

  db_subnet_group_name   = aws_db_subnet_group.db_subnets.name
  vpc_security_group_ids = [aws_security_group.db.id]

  multi_az            = false
  publicly_accessible = false
  storage_encrypted   = true
  deletion_protection = false
  skip_final_snapshot = true

  backup_retention_period = 7

  tags = {
    Name = "${var.project_name}-rds"
  }
}
