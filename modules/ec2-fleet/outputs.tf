output "asg_name" {
  value = aws_autoscaling_group.this.name
}

output "security_group_id" {
  value = module.security_group.id
}
