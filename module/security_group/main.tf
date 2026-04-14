# --------------------------------------
# Security Group For Nginx Instance
# --------------------------------------
resource "aws_security_group" "nginx_sg" {
  name        = var.sg_name
  description = var.desc
  vpc_id      = var.vpc_id

  tags = merge(var.tags, { Name = var.sg_name })
}

# Allow SSH through MY_IP
resource "aws_vpc_security_group_ingress_rule" "allow_ssh_from_myip" {
  security_group_id = aws_security_group.nginx_sg.id
  ip_protocol       = var.protocol
  cidr_ipv4         = var.my_ip
  from_port         = var.ssh_port
  to_port           = var.ssh_port
}

# Allow http through All ipv4 range
resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv4" {
  security_group_id = aws_security_group.nginx_sg.id
  ip_protocol       = var.protocol
  cidr_ipv4         = var.all_ipv4_traffic
  from_port         = var.http_port
  to_port           = var.http_port
}

# Allow http through All ipv6 range
resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv6" {
  security_group_id = aws_security_group.nginx_sg.id
  ip_protocol       = var.protocol
  cidr_ipv6         = var.all_ipv6_traffic
  from_port         = var.http_port
  to_port           = var.http_port
}

# Allow https through All ipv4 range
resource "aws_vpc_security_group_ingress_rule" "allow_https_ipv4" {
  security_group_id = aws_security_group.nginx_sg.id
  ip_protocol       = var.protocol
  cidr_ipv4         = var.all_ipv4_traffic
  from_port         = var.https_port
  to_port           = var.https_port
}

# Allow https through All ipv6 range
resource "aws_vpc_security_group_ingress_rule" "allow_https_ipv6" {
  security_group_id = aws_security_group.nginx_sg.id
  ip_protocol       = var.protocol
  cidr_ipv6         = var.all_ipv6_traffic
  from_port         = var.https_port
  to_port           = var.https_port
}

# Allow all outboud range
resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  security_group_id = aws_security_group.nginx_sg.id
  cidr_ipv4         = var.all_ipv4_traffic
  ip_protocol       = "-1"
}