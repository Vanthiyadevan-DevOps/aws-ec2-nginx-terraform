output "cw_metric_arn" {
  value = aws_cloudwatch_metric_alarm.cpu_utilization.arn
}

output "cloudwatch_metric_name" {
  value = aws_cloudwatch_metric_alarm.cpu_utilization.alarm_name
}