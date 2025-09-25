output "resource_id" {
  value = aws_api_gateway_resource.route.id
}

output "method_id" {
  value = aws_api_gateway_method.route_method.id
}

output "integration_id" {
  value = aws_api_gateway_integration.route_integration.id
}
