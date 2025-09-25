resource "aws_api_gateway_rest_api" "lambda_api" {
  name        = "lambda_api"
  description = "API Gateway for Lambda function"
}

resource "aws_api_gateway_deployment" "lambda_deployment" {
  rest_api_id = aws_api_gateway_rest_api.lambda_api.id
}

resource "aws_api_gateway_stage" "lambda_stage" {
  rest_api_id   = aws_api_gateway_rest_api.lambda_api.id
  deployment_id = aws_api_gateway_deployment.lambda_deployment.id
  stage_name    = "prod"
}

module "hello_world_route" {
  source                 = "./modules/apigateway_route"
  rest_api_id            = aws_api_gateway_rest_api.lambda_api.id
  rest_api_execution_arn = aws_api_gateway_rest_api.lambda_api.execution_arn
  parent_resource_id     = aws_api_gateway_rest_api.lambda_api.root_resource_id
  lambda_invoke_arn      = module.hello_world_lambda.lambda_invoke_arn
  lambda_function_name   = module.hello_world_lambda.lambda_function_name
  path_part              = "hello"
  http_method            = "GET"
}

module "example_lambda_route" {
  source                 = "./modules/apigateway_route"
  rest_api_id            = aws_api_gateway_rest_api.lambda_api.id
  rest_api_execution_arn = aws_api_gateway_rest_api.lambda_api.execution_arn
  parent_resource_id     = aws_api_gateway_rest_api.lambda_api.root_resource_id
  lambda_invoke_arn      = module.example_lambda.lambda_invoke_arn
  lambda_function_name   = module.example_lambda.lambda_function_name
  path_part              = "lambda"
  http_method            = "GET"
}
