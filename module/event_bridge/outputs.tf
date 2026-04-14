output "event_rule_arn" {
  value = aws_cloudwatch_event_rule.daily_ami_backup_event_rule.arn
}

output "event_bridge_rule_name" {
  value = aws_cloudwatch_event_rule.daily_ami_backup_event_rule.name
}