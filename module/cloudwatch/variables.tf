variable "alarm_name" {
  type    = string
  default = "Nginx-CPU-Utilization-GreaterThanOrEqual-80"
}

variable "com_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "static" {
  type    = string
  default = "Average"
}

variable "tags" {
  type = map(string)
}

variable "eval_time" {
  type    = number
  default = 2
}

variable "alram_desc" {
  type    = string
  default = "Threshold Above 80 percentage"
}

variable "time_period" {
  type    = number
  default = 300
}

variable "thresh" {
  type    = number
  default = 80
}

variable "instance_id" {
  type = string
}

variable "sns_alarm_arn" {
  type = string
}