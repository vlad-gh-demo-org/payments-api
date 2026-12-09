resource "aws_iam_role" "payments" {
  name = "payments-api"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{ Action = "sts:AssumeRole", Effect = "Allow", Principal = { Service = "ecs-tasks.amazonaws.com" } }]
  })
}

# INC-2041: rotate DB credentials, new secret version
resource "aws_secretsmanager_secret_rotation" "payments_db" {
  secret_id           = "payments/db"
  rotation_lambda_arn = "arn:aws:lambda:us-east-1:000000000000:function:rotate-db"
  rotation_rules { automatically_after_days = 1 }
}
