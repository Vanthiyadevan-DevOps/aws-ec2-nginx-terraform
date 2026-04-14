output "sns_alarm_arn" {
  value = aws_sns_topic.cw_alarm_sns.arn
}

output "sns_topic_name" {
  value = aws_sns_topic.cw_alarm_sns.name
}