output "cognito_user_pool_arn" {
  value = aws_cognito_user_pool.swift_lift_club_user_pool.arn
}

output "cognito_user_pool_client_name" {
  value = aws_cognito_user_pool_client.swift_lift_club_user_pool_client.name
}

output "cognito_user_pool_endpoint" {
  value = aws_cognito_user_pool.swift_lift_club_user_pool.endpoint
}

output "cognito_user_pool_id" {
  value = aws_cognito_user_pool.swift_lift_club_user_pool.id
}

output "cognito_user_pool_client_id" {
  value = aws_cognito_user_pool_client.swift_lift_club_user_pool_client.id
}

output "swift_lift_club_driver_pool_client_id" {
  value = aws_cognito_user_pool_client.swift_lift_club_driver_pool_client.id
}