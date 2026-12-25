# A customer-managed KMS key with an alias, rotated yearly.
module "tags" {
  source      = "../tags"
  name        = var.alias
  environment = var.environment
  team        = var.team
}

resource "aws_kms_key" "this" {
  description         = var.description
  enable_key_rotation = true
  tags                = module.tags.tags
}

resource "aws_kms_alias" "this" {
  name          = "alias/${var.alias}"
  target_key_id = aws_kms_key.this.key_id
}
