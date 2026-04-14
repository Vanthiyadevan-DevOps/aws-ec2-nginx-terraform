variable "lambda_funtion_name" {
  type    = string
  default = "ami_backup_lamda_tigger"
}

variable "role_name" {
  type    = string
  default = "lambda-backup-function-trigger"
}

variable "tags" {
  type = map(string)
}

variable "lambda_role_name" {
  type    = string
  default = "ami-backup-lambda-role"
}

variable "lambda_timeout_seconds" {
  type    = number
  default = 300
}

variable "lambda_memory_mb" {
  type    = number
  default = 256
}

variable "lambda_description" {
  type    = string
  default = "BackUp the Nginx Instance AMI in Perticular Interval"
}

variable "backup_ami_policy_name" {
  type    = string
  default = "ami-backup-policy"
}

variable "lambda_log_retention_days" {
  type    = number
  default = 3
}


# backup python file variables
# AMI naming + retention
variable "backup_tag_key" {
  type    = string
  default = "Backup"
}
variable "backup_tag_value" {
  type    = string
  default = "ami"
}
variable "retention_days" {
  type    = number
  default = 3
}
variable "ami_name_prefix" {
  type    = string
  default = "Nginx"
}
variable "no_reboot" {
  type    = bool
  default = true
}