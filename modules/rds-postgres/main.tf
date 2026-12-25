# A PostgreSQL instance in the database subnets, encrypted, reachable on 5432
# only from the CIDR blocks the caller names.
module "tags" {
  source      = "../tags"
  name        = var.identifier
  environment = var.environment
  team        = var.team
}

module "key" {
  source      = "../kms-key"
  alias       = "${var.identifier}-rds"
  environment = var.environment
  team        = var.team
}

module "security_group" {
  source        = "../security-group"
  name          = "${var.identifier}-postgres"
  vpc_id        = var.vpc_id
  port          = 5432
  ingress_cidrs = var.ingress_cidrs
  environment   = var.environment
  team          = var.team
}

resource "aws_db_subnet_group" "this" {
  name       = var.identifier
  subnet_ids = var.subnet_ids
  tags       = module.tags.tags
}

resource "aws_db_instance" "this" {
  identifier                  = var.identifier
  engine                      = "postgres"
  engine_version              = var.engine_version
  instance_class              = var.instance_class
  allocated_storage           = var.storage_gb
  storage_encrypted           = true
  kms_key_id                  = module.key.key_arn
  db_subnet_group_name        = aws_db_subnet_group.this.name
  vpc_security_group_ids      = [module.security_group.id]
  manage_master_user_password = true
  username                    = "larkspan_admin"
  backup_retention_period     = var.backup_retention_days
  skip_final_snapshot         = false
  final_snapshot_identifier   = "${var.identifier}-final"
  tags                        = module.tags.tags
}
