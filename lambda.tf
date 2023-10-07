# resource "aws_iam_role" "lambda_role" {
#   name               = "cvrDkTitleLambdaRole"
#   assume_role_policy = data.aws_iam_policy_document.lambda_policy.json
# }

# resource "aws_iam_role_policy" "lambda_s3_access" {
#   name   = "LambdaS3AccessPolicy"
#   role   = aws_iam_role.lambda_role.id
#   policy = data.aws_iam_policy_document.s3_access_policy.json

# }

# resource "aws_iam_role_policy_attachment" "lambda_logs" {
#   role       = aws_iam_role.lambda_role.name
#   policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
# }

# resource "aws_lambda_function" "cvr_dk" {
#   function_name = "cvrDkTitleFunction"
#   handler       = "index.handler"
#   runtime       = "nodejs18.x"
#   role          = aws_iam_role.lambda_role.arn
#   s3_bucket     = "krille-unikt-navn-hihi"
#   s3_key        = "index.js.zip"
# }

# resource "aws_api_gateway_rest_api" "api" {
#   name        = "CvrTitleAPI"
#   description = "API for fetching cvr.dk title"
# }

# resource "aws_api_gateway_method" "root_get" {
#   rest_api_id   = aws_api_gateway_rest_api.api.id
#   resource_id   = aws_api_gateway_rest_api.api.root_resource_id
#   http_method   = "GET"
#   authorization = "NONE"
# }

# resource "aws_api_gateway_integration" "root_get_integration" {
#   rest_api_id             = aws_api_gateway_rest_api.api.id
#   resource_id             = aws_api_gateway_rest_api.api.root_resource_id
#   http_method             = aws_api_gateway_method.root_get.http_method
#   integration_http_method = "POST"
#   type                    = "AWS_PROXY"
#   uri                     = aws_lambda_function.cvr_dk.invoke_arn
# }

# resource "aws_lambda_permission" "apigw" {
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.cvr_dk.function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn    = "${aws_api_gateway_rest_api.api.execution_arn}/*/*"
# }

# resource "aws_api_gateway_deployment" "deployment" {
#   depends_on  = [aws_api_gateway_integration.root_get_integration]
#   rest_api_id = aws_api_gateway_rest_api.api.id
#   stage_name  = "test"
# }
