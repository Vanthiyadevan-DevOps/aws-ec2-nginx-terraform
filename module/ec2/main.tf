# --------------------------------
# Data Source Subnet AZ's 
# --------------------------------
data "aws_availability_zones" "az" {
  state = "available"
}
# --------------------------------------
# EC2 Instance With Nginx Creation 
# --------------------------------------
resource "aws_instance" "nginx_instance" {
  ami               = var.ami
  instance_type     = var.instance_typ
  key_name          = var.key_name
  availability_zone = data.aws_availability_zones.az.names[0]
  user_data_base64  = filebase64("${path.module}/nginx.sh")

  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.instance_sg_id]

  root_block_device {
    volume_size = var.vol_size[1]
    volume_type = var.vol_typ
  }

  tags = merge(var.tags, { Name = var.name }, { (var.backup_tag_key) = var.backup_tag_value })
}