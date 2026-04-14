variable "vpc_id" {
  type = string
}

variable "subnet_cidr" {
  type    = string
  default = "20.1.1.0/27"
}

variable "subnet_name" {
  type    = string
  default = "public_subnet"
}

variable "tags" {

}