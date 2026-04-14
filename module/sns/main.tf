# --------------------------------
# SNS topic for Cloudwatch Alarm
# --------------------------------
resource "aws_sns_topic" "cw_alarm_sns" {
  name              = var.sns_topic_name
  kms_master_key_id = var.kms_key

  tags = merge(var.tags, { Name = var.sns_topic_name })
}

# -------------------------------------
# SNS Email Subscription Alarm topic
# -------------------------------------
resource "aws_sns_topic_subscription" "email_sub" {
  topic_arn = aws_sns_topic.cw_alarm_sns.arn
  protocol  = var.sns_protocol
  endpoint  = var.alarm_mail_id
}

data "aws_caller_identity" "current" {}

# -------------------------------------------
# Allow CloudWatch to publish to this topic
# -------------------------------------------
data "aws_iam_policy_document" "sns_cw_publish" {
  statement {
    sid     = "AllowCloudWatchAlarmsPublish"
    effect  = "Allow"
    actions = ["SNS:Publish"]

    resources = [aws_sns_topic.cw_alarm_sns.arn]

    principals {
      type        = "Service"
      identifiers = ["cloudwatch.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [data.aws_caller_identity.current.account_id]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values = [
        "arn:aws:cloudwatch:${var.region}:${data.aws_caller_identity.current.account_id}:alarm:*"
      ]
    }
  }
}


# -------------------------------------------
# SNS topic policy 
# -------------------------------------------
resource "aws_sns_topic_policy" "cw_alarm_policy" {
  arn    = aws_sns_topic.cw_alarm_sns.arn
  policy = data.aws_iam_policy_document.sns_cw_publish.json
}