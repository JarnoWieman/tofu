variable "rest_api_execution_arn" {
  description = "Execution ARN of the API Gateway REST API"
  type        = string
}
variable "rest_api_id" {
  description = "ID of the API Gateway REST API"
  type        = string
}

variable "parent_resource_id" {
  description = "Parent resource ID (usually root resource)"
  type        = string
}

variable "lambda_invoke_arn" {
  description = "Lambda function invoke ARN"
  type        = string
}

variable "lambda_function_name" {
  description = "Lambda function name"
  type        = string
}

variable "path_part" {
  description = "Path part for the resource (e.g. 'hello')"
  type        = string
}

variable "http_method" {
  description = "HTTP method (e.g. 'GET', 'POST')"
  type        = string
}
