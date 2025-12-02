resource "aws_iam_policy" "terminology_ec2" {
  name        = "ohn-${var.environment}-terminology_server"
  path        = "/"
  description = "Policy for Terminology server for ${var.environment}."
  policy      = templatefile("policies/ec2-terminology-server-policy.json", {})
  tags        = local.tags
}

# data "aws_ami" "ubuntu_linux" {
#   most_recent = true
#   owners      = ["099720109477"] # Canonical
#   filter {
#     name   = "name"
#     values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-arm64-server-20230605"]
#     # Moved to manual upgrades because instance id's were changing rapidly
#   }
#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }
# }

resource "aws_security_group" "terminology_server" {
  name        = "ohn-${var.environment}-terminology_server"
  description = "Security Group for Terminology Server in ${var.environment}"
  vpc_id      = module.vpc.vpc_id
  tags        = local.tags
}

resource "aws_security_group_rule" "terminology-egress-all" {
  description       = "Allow Terminology Server in ${var.environment} to access anything they require. All egress allowed."
  type              = "egress"
  security_group_id = aws_security_group.terminology_server.id
  from_port         = 0
  to_port           = 0
  protocol          = "all"
  cidr_blocks       = ["0.0.0.0/0"]
}

resource "aws_security_group_rule" "terminology-ingres-80" {
  description       = "Allow Terminology Server in ${var.environment} to be accessible in the network."
  type              = "ingress"
  security_group_id = aws_security_group.terminology_server.id
  from_port         = 80
  to_port           = 80
  protocol          = "all"
  cidr_blocks       = ["10.0.0.0/16"]
}

module "terminology_server_instance" {
  enabled                      = var.create_terminology_server
  source                       = "cloudposse/ec2-instance/aws"
  version                      = "1.6.1"
  vpc_id                       = module.vpc.vpc_id
  security_groups              = [aws_security_group.terminology_server.id]
  subnet                       = module.vpc.private_subnets[1]
  associate_public_ip_address  = false
  name                         = "terminology_server"
  namespace                    = "ohn"
  instance_type                = "r7g.large"
  stage                        = var.environment
  region                       = var.aws_region
  root_volume_size             = 40
  ami                          = "ami-0a1be4fe1a8b3290e"
  security_group_enabled       = false
  kms_key_id                   = module.kms_key.key_arn
  root_block_device_kms_key_id = module.kms_key.key_arn
  ssh_key_pair                 = module.terminology_server_key_pair.key_pair_name

}

module "terminology_server_key_pair" {

  source             = "terraform-aws-modules/key-pair/aws"
  version            = "2.0.3"
  key_name           = "ohn-${var.environment}-terminology-server"
  create_private_key = true
}

resource "aws_iam_role_policy_attachment" "terminology_server" {
  count      = var.create_terminology_server ? 1 : 0
  role       = module.terminology_server_instance.role
  policy_arn = aws_iam_policy.terminology_ec2.arn
}


module "terminology_server_private_pem" {
  enabled = var.create_terminology_server

  source  = "cloudposse/ssm-parameter-store/aws"
  version = "0.11.0"

  parameter_write = [
    {
      name        = "/${var.environment}/${var.app}/terminology/ssh/private"
      value       = module.terminology_server_key_pair.private_key_pem
      type        = "SecureString"
      overwrite   = "true"
      description = "${var.app} Terminology server private ssh key in ${var.environment}"
    }
  ]
  tags    = local.tags
  kms_arn = module.kms_key.key_arn
}

module "terminology_server_public_pem" {

  enabled = var.create_terminology_server

  source  = "cloudposse/ssm-parameter-store/aws"
  version = "0.11.0"

  parameter_write = [
    {
      name        = "/${var.environment}/${var.app}/terminology/ssh/public"
      value       = module.terminology_server_key_pair.public_key_pem
      type        = "SecureString"
      overwrite   = "true"
      description = "${var.app} Terminology server public ssh key in ${var.environment}"
    }
  ]
  tags    = local.tags
  kms_arn = module.kms_key.key_arn
}

