output "name" {
  description = "The lambda function name"
  value       = aws_lambda_function.lambda_function.function_name
}

output "arn" {
  description = "The lambda ARN"
  value       = aws_lambda_function.lambda_function.arn
}

output "version" {
  description = "The function version that is deployed"
  value       = aws_lambda_function.lambda_function.version
}

output "qualified_arn" {
  description = "The function qualified ARN"
  value       = aws_lambda_function.lambda_function.qualified_arn
}

output "url_hostnames" {
  description = "The hostname for the lambda function urls"
  value       = { for alias, url in merge(aws_lambda_function_url.function_url, aws_lambda_function_url.opennext_function_url) : alias => trimsuffix(trimprefix(url.function_url, "https://"), "/") }
}
