# ----------------------------------------
# Public Subnet Route Table Creation 
# ----------------------------------------
resource "aws_route_table" "pub_rt" {
  vpc_id = var.vpc_id

  route {
    cidr_block = var.all_traffic
    gateway_id = var.igw_id
  }

  tags = merge(var.tags, { Name = var.pub_rt_name })
}

# ------------------------------------------
# Public Subnet Route Table Association 
# ------------------------------------------
resource "aws_route_table_association" "pub_rt_associ" {
  subnet_id      = var.subnet_id
  route_table_id = aws_route_table.pub_rt.id
}