variable "name" {
  type = string
}

variable "ami_id" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t3.large"
}

variable "desired" {
  type    = number
  default = 2
}

variable "min_size" {
  description = "Null keeps the fleet at its desired size."
  type        = number
  default     = null
}

variable "user_data" {
  type    = string
  default = null
}

variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "port" {
  type    = number
  default = 22
}

variable "ingress_cidrs" {
  type    = list(string)
  default = []
}

variable "environment" {
  type = string
}

variable "team" {
  type = string
}
