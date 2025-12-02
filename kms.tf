
module "kms_key" {
  source                  = "cloudposse/kms-key/aws"
  version                 = "0.12.2"
  namespace               = "ohn"
  name                    = "data"
  description             = "KMS key user for care in ${var.environment} within ${var.aws_region}"
  deletion_window_in_days = 10
  enable_key_rotation     = true
  environment             = var.environment
  policy                  = data.aws_iam_policy_document.kms.json
  tags                    = local.tags
}


data "aws_iam_policy_document" "kms" {
  policy_id = "key-default-1"
  statement {
    sid    = "Enable IAM User Permissions"
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${var.aws_account_id}:root"]
    }

    actions = [
      "kms:*",
    ]

    resources = [
      "*",
    ]
  }
  statement {
    sid    = "Allow CloudWatch for CMK"
    effect = "Allow"
    actions = [
      "kms:Decrypt",
      "kms:GenerateDataKey*"
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudwatch.amazonaws.com"]
    }
    resources = [
      "*"
    ]
  }
  statement {
    sid    = "Allow SES for CMK"
    effect = "Allow"
    actions = [
      "kms:Decrypt",
      "kms:GenerateDataKey"
    ]

    principals {
      type        = "Service"
      identifiers = ["ses.amazonaws.com"]
    }
    resources = [
      "*"
    ]
  }

  statement {
    sid    = "Allow SNS for CMK"
    effect = "Allow"
    actions = [
      "kms:Decrypt",
      "kms:GenerateDataKey*"
    ]

    principals {
      type        = "Service"
      identifiers = ["sns.amazonaws.com"]
    }
    resources = [
      "*"
    ]
  }

  statement {
    sid    = "Allow S3 for CMK"
    effect = "Allow"
    actions = [
      "kms:Decrypt",
      "kms:GenerateDataKey*"
    ]

    principals {
      type        = "Service"
      identifiers = ["s3.amazonaws.com"]
    }
    resources = [
      "*"
    ]
  }

  statement {
    sid    = "Allow Cloudwatch Logs for CMK"
    effect = "Allow"
    actions = [
      "kms:Encrypt*",
      "kms:Decrypt*",
      "kms:ReEncrypt*",
      "kms:GenerateDataKey*",
      "kms:Describe*"
    ]

    principals {
      type        = "Service"
      identifiers = ["logs.${var.aws_region}.amazonaws.com"]
    }
    resources = [
      "*"
    ]
    condition {
      test     = "ArnLike"
      variable = "kms:EncryptionContext:aws:logs:arn"
      values   = ["arn:aws:logs:${var.aws_region}:${var.aws_account_id}:*"]
    }
  }
  statement {
    sid    = "Allow EventBridge"
    effect = "Allow"
    actions = [
      "kms:ReEncrypt*",
      "kms:GenerateDataKey*",
      "kms:Encrypt*",
      "kms:DescribeKey",
      "kms:Decrypt*",
      "kms:CreateGrant*"
    ]

    principals {
      type        = "Service"
      identifiers = ["events.amazonaws.com"]
    }
    resources = [
      "*"
    ]
  }
}