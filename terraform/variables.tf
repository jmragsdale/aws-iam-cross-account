variable "region" {
  type    = string
  default = "us-east-1"
}

variable "identity_account_id" {
  type        = string
  description = "Account that holds the calling principal"
}

variable "identity_role_name" {
  type    = string
  default = "engineer"
}

variable "external_id" {
  type        = string
  description = "Shared secret to defeat the confused-deputy problem on AssumeRole"
}

variable "allowed_source_cidrs" {
  type    = list(string)
  default = ["203.0.113.0/24"]
}

variable "project_tag" {
  type    = string
  default = "portfolio"
}

variable "app_bucket" {
  type        = string
  description = "S3 bucket the role may read"
}
