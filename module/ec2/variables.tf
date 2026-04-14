variable "ami" {
  type    = string
  default = "ami-0b6c6ebed2801a5cb"
}

variable "instance_typ" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type    = string
  default = "vickey_pem"
}

variable "subnet_id" {
  type = string
}

variable "instance_sg_id" {
  type = string
}

variable "vol_size" {
  type    = list(number)
  default = [8, 15, 20]
}

variable "vol_typ" {
  type    = string
  default = "gp3"
}

variable "name" {
  type    = string
  default = "Nginx-Instance"
}

variable "tags" {
  type = map(string)
}


# AMI naming + backup
variable "backup_tag_key" {
  type    = string
  default = "Backup"
}
variable "backup_tag_value" {
  type    = string
  default = "ami"
}