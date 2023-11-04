output "lambda_arn" {
    value = aws_lambda_function.cvr_dk.invoke_arn
    description = "The ARN of the Lambda function"
}