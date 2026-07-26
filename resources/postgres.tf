resource "aws_security_group" "postgres" {
  name = "postgres-sg"

  ingress {
    description     = "PostgreSQL from Django"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.django.id]  # only the app can reach DB
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_instance" "django" {
  identifier           = "django-db"
  engine               = "postgres"
  engine_version       = "16"
  instance_class       = "db.t3.micro"      # free tier eligible
  allocated_storage    = 20
  db_name              = "djangodb"
  username             = "django"
  password             = var.db_password    # put in tfvars, never hardcode
  skip_final_snapshot  = true               # lab only; remove for real envs
  publicly_accessible  = false
  vpc_security_group_ids = [aws_security_group.postgres.id]
}

output "db_endpoint" {
  value = aws_db_instance.django.address
}