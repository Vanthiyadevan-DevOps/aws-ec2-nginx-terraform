# --------------------------------
# EIP Creation 
# --------------------------------
resource "aws_eip" "eip" {
  domain = "vpc"

  tags = merge(var.tags, { Name = var.eip_name })
}

# -----------------------------------
# EIP Association to Nginx Instance 
# -----------------------------------
resource "aws_eip_association" "eip_assoc" {
  instance_id   = var.instance_id
  allocation_id = aws_eip.eip.id
}

