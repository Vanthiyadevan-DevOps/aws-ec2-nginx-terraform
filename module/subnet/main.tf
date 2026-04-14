# --------------------------------
# Data Source Subnet AZ's 
# --------------------------------
data "aws_availability_zones" "all_available" {
  state = "available"
}
# --------------------------------
# Public Subnet Creation 
# --------------------------------
resource "aws_subnet" "az_1" {
  vpc_id            = var.vpc_id
  cidr_block        = var.subnet_cidr
  availability_zone = data.aws_availability_zones.all_available.names[0]

  tags = merge(var.tags, { Name = var.subnet_name })
}