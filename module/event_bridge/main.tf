# --------------------------------------
# EventBridge schedule (daily)
# --------------------------------------
resource "aws_cloudwatch_event_rule" "daily_ami_backup_event_rule" {
  name                = var.daily_ami_backup_event_rule_name
  description         = var.description
  schedule_expression = var.schedule_expr

  tags = merge(var.tags, { Name = var.daily_ami_backup_event_rule_name })
}

# --------------------------------------
# EventBridge Lambda Target
# --------------------------------------
resource "aws_cloudwatch_event_target" "lambda_target" {
  rule      = aws_cloudwatch_event_rule.daily_ami_backup_event_rule.name
  target_id = "AmiBackupLambda"
  arn       = var.lambda_arn
}

# --------------------------------------
# Allow EventBridge to invoke Lambda
# --------------------------------------
resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = var.lambda_permmisson_statement_id
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_funtion_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.daily_ami_backup_event_rule.arn
}

