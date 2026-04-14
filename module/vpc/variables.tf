variable "tags" {
  type = map(string)
}

variable "vpc_name" {
  type    = string
  default = "Main-VPC"
}

variable "vpc_cidr" {
  type    = string
  default = "20.1.0.0/16"
}

variable "boolean" {
  type    = bool
  default = true
}