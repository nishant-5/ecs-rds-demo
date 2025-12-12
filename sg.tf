# Security group for application (ECS tasks)
resource "aws_security_group" "app" {
  name        = "${var.project_name}-app-sg"
  description = "Security group for ECS app tasks"
  vpc_id      = aws_vpc.main.id

  # Inbound from ALB will be added later; for now, keep it closed.
  ingress {
    description = "Allow HTTP from anywhere (TEMP - replace with ALB SG later)"
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress{
    description = "Allow port 22 on my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["110.235.236.214/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-app-sg"
  }
}

# Security group for RDS
resource "aws_security_group" "db" {
  name        = "${var.project_name}-db-sg"
  description = "Security group for RDS DB"
  vpc_id      = aws_vpc.main.id

  # Allow DB port from app SG only
  ingress {
    description              = "DB access from app tier"
    from_port                = 3306
    to_port                  = 3306
    protocol                 = "tcp"
    security_groups          = [aws_security_group.app.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-db-sg"
  }
}
