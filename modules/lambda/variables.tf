variable "role_name" {
  description = "Name for the Lambda execution role"
  type        = string
  default     = null
}

variable "policy_name" {
  description = "Name for the Lambda DynamoDB policy"
  type        = string
  default     = null
}

variable "dynamodb_arn" {
  description = "DynamoDB table ARN"
  type        = string
  default     = null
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
  default     = {}
}

locals {
  effective_role_name   = var.role_name != null ? var.role_name : "${var.function_name}_role"
  effective_policy_name = var.policy_name != null ? var.policy_name : "${var.function_name}_policy"
}
