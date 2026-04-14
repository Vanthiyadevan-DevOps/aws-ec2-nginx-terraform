locals {
  comman_tags = {
    Project    = var.prj
    Owner      = var.owner
    Env        = var.environment["dev"]
    Maintainer = var.maintainer
  }
}

# module vpc
module "vpc" {
  source = "./module/vpc"
  tags   = local.comman_tags
}

# module internet gateway
module "igw" {
  source = "./module/igw"
  tags   = local.comman_tags
  vpc_id = module.vpc.vpc_id
}

# module subnet
module "subnet" {
  source = "./module/subnet"
  tags   = local.comman_tags
  vpc_id = module.vpc.vpc_id
}

# module route_table
module "route_table" {
  source    = "./module/route_table"
  tags      = local.comman_tags
  igw_id    = module.igw.igw_id
  subnet_id = module.subnet.subnet_id
  vpc_id    = module.vpc.vpc_id
}

# module security group
module "sg" {
  source = "./module/security_group"
  tags   = local.comman_tags
  my_ip  = var.my_ip
  vpc_id = module.vpc.vpc_id
}

# module Elastic IP
module "eip" {
  source      = "./module/eip"
  tags        = local.comman_tags
  instance_id = module.ec2.instance_id
}

# module ec2
module "ec2" {
  source         = "./module/ec2"
  tags           = local.comman_tags
  instance_sg_id = module.sg.instance_sg_id
  subnet_id      = module.subnet.subnet_id
}

# module cloudwatch
module "cloudwatch" {
  source      = "./module/cloudwatch"
  tags        = local.comman_tags
  sns_alarm_arn   = module.sns.sns_alarm_arn
  instance_id = module.ec2.instance_id
}

# module sns
module "sns" {
  source        = "./module/sns"
  tags          = local.comman_tags
  alarm_mail_id = var.alarm_mail_id
  region        = var.region
}

# module lambda
module "lambda" {
  source = "./module/lambda"
  tags   = local.comman_tags
}

# module event bridge
module "event" {
  source              = "./module/event_bridge"
  tags                = local.comman_tags
  lambda_arn          = module.lambda.lambda_arn
  lambda_funtion_name = module.lambda.lambda_funtion_name
}