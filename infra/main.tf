terraform {
  required_version = ">= 1.6"
}

resource "aws_db_instance" "payments" {
  identifier        = "payments"
  engine            = "postgres"
  instance_class    = "db.t3.medium"
  allocated_storage = 20
}
