# --------------------------------
# VPC Creation 
# --------------------------------
resource "aws_vpc" "main_vpc" {
  cidr_block = var.vpc_cidr

  enable_dns_hostnames = var.boolean
  enable_dns_support   = var.boolean

  tags = merge(var.tags, { Name = var.vpc_name })
}