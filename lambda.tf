module "example_lambda" {
  source        = "./modules/lambda"
  role_name     = "lambda_exec_role"
  policy_name   = "lambda_dynamodb_access"
  dynamodb_arn  = aws_dynamodb_table.example.arn
  function_name = "example_lambda"
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.12"
  filename      = "./functions/example/.build/bootstrap.zip"
  environment_variables = {
    TABLE_NAME = aws_dynamodb_table.example.name
  }
}

module "hello_world_lambda" {
  source        = "./modules/lambda"
  role_name     = "hello_exec_role"
  policy_name   = "hello_dynamodb_access"
  dynamodb_arn  = aws_dynamodb_table.example.arn
  function_name = "hello_world"
  handler       = "bootstrap"
  runtime       = "provided.al2023"
  filename      = "./functions/hello_world/.build/bootstrap.zip"
  environment_variables = {
    TABLE_NAME = aws_dynamodb_table.example.name
  }
}
