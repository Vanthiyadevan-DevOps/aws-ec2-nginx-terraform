variable "sns_topic_name" {
  type    = string
  default = "Nginx-Instance-CPU-Alarm-SNS"
}

variable "tags" {
  type = map(string)
}

variable "kms_key" {
  type      = string
  default   = "alias/aws/sns"
  sensitive = true
}

variable "alarm_mail_id" {
  type = string
}

variable "sns_protocol" {
  type    = string
  default = "email"
}

variable "region" {
  type = string
}