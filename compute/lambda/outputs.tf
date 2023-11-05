output "lambda_arn" {
    value = aws_lambda_function.cvr_dk.invoke_arn
    description = "The ARN of the Lambda function"
}

output new_soure_arn {
    value = aws_lambda_permission.apigw.source_arn
    description = "The source ARN of the Lambda function"
}