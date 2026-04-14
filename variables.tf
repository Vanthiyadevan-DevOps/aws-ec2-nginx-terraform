variable "prj" {
  type    = string
  default = "Chapter-2"
}

variable "owner" {
  type    = string
  default = "DevOps Team"
}

variable "environment" {
  type = map(string)
  default = {
    "dev"     = "dev"
    "staging" = "staging"
    "prod"    = "prod"
  }
}

variable "maintainer" {
  type    = string
  default = "DevOps"
}

variable "my_ip" {
  type      = string
  sensitive = true
}

variable "alarm_mail_id" {
  type    = string
}

variable "region" {
  type    = string
  default = "us-east-1"
}