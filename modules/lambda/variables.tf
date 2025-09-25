variable "role_name" {
  description = "Name for the Lambda execution role"
  type        = string
}

variable "policy_name" {
  description = "Name for the Lambda DynamoDB policy"
  type        = string
}

variable "dynamodb_arn" {
  description = "DynamoDB table ARN"
  type        = string
}

variable "function_name" {
  description = "Lambda function name"
  type        = string
}

variable "handler" {
  description = "Lambda handler"
  type        = string
}

variable "runtime" {
  description = "Lambda runtime"
  type        = string
}

variable "filename" {
  description = "Path to Lambda deployment package"
  type        = string
}

variable "environment_variables" {
  description = "Environment variables for Lambda"
  type        = map(string)
}
