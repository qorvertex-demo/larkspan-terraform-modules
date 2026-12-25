variable "name" {
  description = "The bucket's name, which is global to AWS."
  type        = string
}

variable "acl" {
  description = "A canned ACL (private, log-delivery-write)."
  type        = string
  default     = "private"
}

variable "kms_key_arn" {
  description = "Encrypt with this key; null makes the bucket a key of its own."
  type        = string
  default     = null
}

variable "environment" {
  type = string
}

variable "team" {
  type = string
}
