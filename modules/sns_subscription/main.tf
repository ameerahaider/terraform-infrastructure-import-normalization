resource "aws_sns_topic_subscription" "this" {
  topic_arn                       = var.topic_arn
  protocol                        = var.protocol
  endpoint                        = var.endpoint
  raw_message_delivery            = var.raw_message_delivery
  filter_policy                   = var.filter_policy
  redrive_policy                  = var.redrive_policy
  endpoint_auto_confirms          = var.endpoint_auto_confirms
  confirmation_timeout_in_minutes = var.confirmation_timeout_in_minutes
}

# If subscription is for Lambda, allow SNS to invoke it
resource "aws_lambda_permission" "allow_sns" {
  count = lower(var.protocol) == "lambda" ? 1 : 0

  statement_id  = "AllowExecutionFromSNS"
  action        = "lambda:InvokeFunction"
  function_name = var.endpoint
  principal     = "sns.amazonaws.com"
  source_arn    = var.topic_arn
}
