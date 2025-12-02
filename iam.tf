resource "aws_iam_policy" "ecs_policy" {
  name        = "ohn-${var.environment}-${var.app}"
  path        = "/"
  description = "Policy for ${var.app} ECS services in ${var.environment}."
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "ECSPolicy",
        "Effect" : "Allow",
        "Action" : [
          "logs:*",
          "ssm:*",
          "kms:*",
          "ses:*",
          "sns:*",
          "s3:*",
        ],
        "Resource" : "*"
      },
      {
        "Effect" : "Allow",
        "Action" : [
          "ssmmessages:CreateControlChannel",
          "ssmmessages:CreateDataChannel",
          "ssmmessages:OpenControlChannel",
          "ssmmessages:OpenDataChannel"
        ],
        "Resource" : "*"
      }
    ]
  })

  tags = local.tags
}