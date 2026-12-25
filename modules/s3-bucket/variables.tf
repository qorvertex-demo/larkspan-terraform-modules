variable "name" {
  description = "The bucket's name, which is global to AWS."
  type        = string
}

variable "versioning" {
  description = "Keep every version of every object."
  type        = bool
  default     = true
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
