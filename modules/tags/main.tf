# The tags every Larkspan resource carries. Every other module calls this one,
# so a change to a tag key here reaches every bucket, key, database and fleet.
variable "name" {
  description = "What the resource is (larkspan-log-archive)."
  type        = string
}

variable "environment" {
  type = string
}

variable "team" {
  description = "The team that owns it: cloud, cicd or deployments."
  type        = string
}

variable "extra" {
  type    = map(string)
  default = {}
}

locals {
  base = {
    Name        = var.name
    Environment = var.environment
    Team        = var.team
    ManagedBy   = "terraform"
  }
}

output "tags" {
  value = merge(local.base, var.extra)
}
