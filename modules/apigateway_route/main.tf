resource "aws_api_gateway_resource" "route" {
  rest_api_id = var.rest_api_id
  parent_id   = var.parent_resource_id
  path_part   = var.path_part
}

resource "aws_api_gateway_method" "route_method" {
  rest_api_id   = var.rest_api_id
  resource_id   = aws_api_gateway_resource.route.id
  http_method   = var.http_method
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "route_integration" {
  rest_api_id             = var.rest_api_id
  resource_id             = aws_api_gateway_resource.route.id
  http_method             = aws_api_gateway_method.route_method.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = var.lambda_invoke_arn
}

resource "aws_lambda_permission" "apigw_lambda" {
  statement_id  = "AllowAPIGatewayInvoke-${var.path_part}-${var.http_method}"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${var.rest_api_execution_arn}/*/*"
}
