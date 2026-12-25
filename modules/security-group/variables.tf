variable "name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "port" {
  type = number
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
