# A security group that admits one port from a list of CIDR blocks.
module "tags" {
  source      = "../tags"
  name        = var.name
  environment = var.environment
  team        = var.team
}

resource "aws_security_group" "this" {
  name   = var.name
  vpc_id = var.vpc_id
  tags   = module.tags.tags
}

resource "aws_vpc_security_group_ingress_rule" "cidr" {
  for_each          = toset(var.ingress_cidrs)
  security_group_id = aws_security_group.this.id
  cidr_ipv4         = each.value
  from_port         = var.port
  to_port           = var.port
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.this.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
