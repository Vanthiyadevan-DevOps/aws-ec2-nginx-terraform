variable "daily_ami_backup_event_rule_name" {
  type    = string
  default = "Daily-AMI-Backup-Rule"
}

variable "description" {
  type    = string
  default = "Triggers AMI backup Lambda on schedule"
}



# EventBridge schedule
# Examples:
# - "rate(1 day)"
# - "cron(0 1 * * ? *)"    -> 01:00 UTC daily
# - "cron(*/1 * * * ? *)"  -> Every One minutes
variable "schedule_expr" {
  type    = string
  default = "rate(5 minutes)"
}

variable "lambda_permmisson_statement_id" {
  type    = string
  default = "AllowExecutionFromEventBridge"
}

variable "lambda_arn" {
  type = string
}

variable "lambda_funtion_name" {
  type = string
}

variable "tags" {
  type = map(string)
}