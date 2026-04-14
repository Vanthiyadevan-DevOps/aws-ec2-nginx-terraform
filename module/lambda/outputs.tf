output "lambda_funtion_name" {
  value = aws_lambda_function.ami_backup.function_name
}

output "lambda_arn" {
  value = aws_lambda_function.ami_backup.arn
}

output "lambda_log_grp_name" {
  value = aws_cloudwatch_log_group.lambda_log.name
}