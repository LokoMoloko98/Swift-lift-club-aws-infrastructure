# Fare Calculation Lambda Function
output "fare-calculation-function-arn" {
  value = aws_lambda_function.fare_calculation.arn
}

output "fare-calculation-function-name" {
  value = aws_lambda_function.fare_calculation.function_name
}

# Trips Table Ops Lambda Function
output "trips-table-ops-function-arn" {
  value = aws_lambda_function.trips_table_ops.arn
}

output "trips-table-ops-function-name" {
  value = aws_lambda_function.trips_table_ops.function_name
}

# Get User Profile Lambda Function
output "get-user-profile-function-arn" {
  value = aws_lambda_function.get_user_profile.arn
}

output "get-user-profile-function-name" {
  value = aws_lambda_function.get_user_profile.function_name
}

# Resend Email Lambda Function
output "resend-email-function-arn" {
  value = aws_lambda_function.resend_email.arn
}

output "resend-email-function-name" {
  value = aws_lambda_function.resend_email.function_name
}

# Trips Table Analytics Lambda Function
output "trips-table-analytics-function-arn" {
  value = aws_lambda_function.trips_analytics.arn
}

output "trips-table-analytics-function-name" {
  value = aws_lambda_function.trips_analytics.function_name
}
