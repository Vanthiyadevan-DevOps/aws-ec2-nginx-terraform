# ---------------------------------------------------------
# Cloud watch Alarm Metrics creation For ( Cpu Utilization )
# ---------------------------------------------------------
resource "aws_cloudwatch_metric_alarm" "cpu_utilization" {
  alarm_name          = var.alarm_name
  alarm_description   = var.alram_desc
  comparison_operator = var.com_operator
  statistic           = var.static
  evaluation_periods  = var.eval_time
  period              = var.time_period
  threshold           = var.thresh
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/EC2"
  metric_name = "CPUUtilization"

  dimensions = {
    InstanceId = var.instance_id
  }

  alarm_actions = [var.sns_alarm_arn]
  # ok_actions    = [var.sns_alarm_arn]


  tags = merge(var.tags, { Name = var.alarm_name })

}