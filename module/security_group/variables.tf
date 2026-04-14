variable "sg_name" {
  type    = string
  default = "Nginx-SG"
}

variable "desc" {
  type    = string
  default = "Access The Nginx Application"
}

variable "vpc_id" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "protocol" {
  type    = string
  default = "tcp"
}

variable "my_ip" {
  type      = string
  sensitive = true
}

variable "ssh_port" {
  type    = number
  default = 22
}

variable "all_ipv4_traffic" {
  type    = string
  default = "0.0.0.0/0"
}

variable "all_ipv6_traffic" {
  type    = string
  default = "::/0"
}

variable "http_port" {
  type    = number
  default = 80
}

variable "https_port" {
  type    = number
  default = 443
}