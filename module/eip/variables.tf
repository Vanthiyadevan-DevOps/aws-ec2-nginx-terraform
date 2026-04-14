variable "instance_id" {
  type = string
}

variable "eip_name" {
  type    = string
  default = "Nginx-EIP"
}

variable "tags" {
  type = map(string)
}