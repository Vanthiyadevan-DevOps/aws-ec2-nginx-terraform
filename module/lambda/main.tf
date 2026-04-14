# -----------------------------------
# Zip build for Lambda code
# -----------------------------------
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda"
  output_path = "${path.module}/build/lambda.zip"
}

# -----------------------------------
# IAM Role for Lambda
# -----------------------------------
resource "aws_iam_role" "lambda_role" {
  name = var.lambda_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "lambdafunction"
        Effect = "Allow"
        Action = "sts:AssumeRole"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}


# --------------------------------------------------------
# Basic CloudWatch logs (AWS managed) Policy Attachment 
# --------------------------------------------------------
resource "aws_iam_role_policy_attachment" "basic_exec" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}


# ---------------------------------------------
# Custom permissions for AMI backup + cleanup
# ---------------------------------------------
data "aws_iam_policy_document" "ami_backup_policy_doc" {
  statement {
    sid    = "CustomAmiBackupPolicy"
    effect = "Allow"
    actions = [
      "ec2:DescribeInstances",
      "ec2:CreateImage",
      "ec2:CreateTags",
      "ec2:DescribeImages",
      "ec2:DeregisterImage",
      "ec2:DeleteSnapshot"
    ]
    resources = ["*"]
  }
}

# -----------------------------------
# AMI backup policy Creation
# -----------------------------------
resource "aws_iam_policy" "ami_backup_policy" {
  name   = var.backup_ami_policy_name
  policy = data.aws_iam_policy_document.ami_backup_policy_doc.json
}

# ----------------------------------------------
# Attache the ami backup policy to same role
# ----------------------------------------------
resource "aws_iam_role_policy_attachment" "attach_ami_backup_policy" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.ami_backup_policy.arn
}

# -------------------------------------------
# Cloud Watch log Creation for lambda log's
# -------------------------------------------
resource "aws_cloudwatch_log_group" "lambda_log" {
  name              = "/aws/lambda/${var.lambda_funtion_name}"
  retention_in_days = var.lambda_log_retention_days
}

# -----------------------------------
# AMI backup lambda trigger funtion
# -----------------------------------
resource "aws_lambda_function" "ami_backup" {
  function_name = var.lambda_funtion_name
  description   = var.lambda_description
  role          = aws_iam_role.lambda_role.arn

  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  runtime = "python3.12"
  handler = "ami_backup_lambda.lambda_handler"

  timeout     = var.lambda_timeout_seconds
  memory_size = var.lambda_memory_mb

  environment {
    variables = {
      BACKUP_TAG_KEY   = var.backup_tag_key
      BACKUP_TAG_VALUE = var.backup_tag_value
      RETENTION_DAYS   = tostring(var.retention_days)
      AMI_NAME_PREFIX  = var.ami_name_prefix
      NO_REBOOT        = tostring(var.no_reboot)
    }
  }

  tags = merge(var.tags, { Name = var.lambda_funtion_name })

  depends_on = [aws_cloudwatch_log_group.lambda_log]
}