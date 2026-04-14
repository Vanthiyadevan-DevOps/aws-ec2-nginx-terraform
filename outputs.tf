output "vpc_id" {
  value = module.vpc.vpc_id
}

output "igw_id" {
  value = module.igw.igw_id
}

output "subnet_id" {
  value = module.subnet.subnet_id
}

output "eip_address" {
  value = module.eip.eip_address
}

output "instance_id" {
  value = module.ec2.instance_id
}

output "cloudwatch_metric_name" {
  value = module.cloudwatch.cloudwatch_metric_name
}

output "sns_topic_name" {
  value = module.sns.sns_topic_name
}

output "lambda_funtion_name" {
  value = module.lambda.lambda_funtion_name
}

output "event_bridge_rule_name" {
  value = module.event.event_bridge_rule_name
}