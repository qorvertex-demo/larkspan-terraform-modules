# An auto-scaling group of identical instances from one launch template, in the
# caller's subnets, behind a security group of its own.
module "tags" {
  source      = "../tags"
  name        = var.name
  environment = var.environment
  team        = var.team
}

module "security_group" {
  source        = "../security-group"
  name          = var.name
  vpc_id        = var.vpc_id
  port          = var.port
  ingress_cidrs = var.ingress_cidrs
  environment   = var.environment
  team          = var.team
}

resource "aws_launch_template" "this" {
  name_prefix            = "${var.name}-"
  image_id               = var.ami_id
  instance_type          = var.instance_type
  user_data              = var.user_data
  vpc_security_group_ids = [module.security_group.id]
  tag_specifications {
    resource_type = "instance"
    tags          = module.tags.tags
  }
}

resource "aws_autoscaling_group" "this" {
  name                = var.name
  desired_capacity    = var.desired
  min_size            = var.min_size != null ? var.min_size : var.desired
  max_size            = var.desired * 2
  vpc_zone_identifier = var.subnet_ids
  launch_template {
    id      = aws_launch_template.this.id
    version = "$Latest"
  }
}
