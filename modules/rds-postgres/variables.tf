variable "identifier" {
  type = string
}

variable "engine_version" {
  type    = string
  default = "14.12"
}

variable "instance_class" {
  type    = string
  default = "db.t4g.medium"
}

variable "storage_gb" {
  type    = number
  default = 50
}

variable "backup_retention_days" {
  type    = number
  default = 7
}

variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "allowed_cidrs" {
  description = "Who may connect on 5432."
  type        = list(string)
}

variable "environment" {
  type = string
}

variable "team" {
  type = string
}
