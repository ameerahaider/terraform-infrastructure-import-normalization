# ==============================================================================
# Lambda Function Module Outputs
# ==============================================================================
# Outputs for the Lambda function resource

# ------------------------------------------------------------------------------
# Function ARN
# ------------------------------------------------------------------------------
output "function_arn" {
  value       = aws_lambda_function.this.arn
  description = "ARN of the Lambda function"
}

# ------------------------------------------------------------------------------
# Function Name
# ------------------------------------------------------------------------------
output "function_name" {
  value       = aws_lambda_function.this.function_name
  description = "Name of the Lambda function"
}

# ------------------------------------------------------------------------------
# Function Invoke ARN
# ------------------------------------------------------------------------------
output "invoke_arn" {
  value       = aws_lambda_function.this.invoke_arn
  description = "Invoke ARN of the Lambda function"
}