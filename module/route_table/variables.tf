variable "tags" {
  type = map(string)
}
variable "vpc_id" {
  type = string
}

variable "all_traffic" {
  type    = string
  default = "0.0.0.0/0"
}

variable "igw_id" {
  type = string
}

variable "pub_rt_name" {
  type    = string
  default = "Pub-Sub-RT"
}

variable "subnet_id" {
  type = string
}