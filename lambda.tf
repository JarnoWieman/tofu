module "example_lambda" {
  source        = "./modules/lambda"
  function_name = "example_lambda"
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.12"
  filename      = "./functions/example/.build/bootstrap.zip"
  environment_variables = {
    TABLE_NAME = aws_dynamodb_table.example.name
  }
}

resource "aws_iam_role_policy" "lambda_dynamodb_access" {
  name = "example_lambda_dynamodb_access"
  role = module.example_lambda.lambda_role_id
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "dynamodb:PutItem",
          "dynamodb:GetItem"
        ],
        Resource = aws_dynamodb_table.example.arn
      }
    ]
  })
}

module "hello_world_lambda" {
  source        = "./modules/lambda"
  function_name = "hello_world"
  handler       = "bootstrap"
  runtime       = "provided.al2023"
  filename      = "./functions/hello_world/.build/bootstrap.zip"
}
