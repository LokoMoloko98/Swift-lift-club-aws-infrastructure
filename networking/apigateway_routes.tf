# Passenger Portal API Gateway Routes
resource "aws_apigatewayv2_route" "fare-calculation" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "GET /passenger/fare"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-fare-calculation-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.swift_lift_club_authorizer.id
}

resource "aws_apigatewayv2_route" "user-profile" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "GET /passenger/user/profile"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-user-profile-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.swift_lift_club_authorizer.id
}

resource "aws_apigatewayv2_route" "passenger-get-weekly-trips" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "GET /passenger/trips/weekly"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-trips-ops-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.swift_lift_club_authorizer.id
}

resource "aws_apigatewayv2_route" "passenger-resend-email" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "POST /passenger/email"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-resend-email-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.swift_lift_club_authorizer.id
}

# Driver Portal API Gateway Routes
resource "aws_apigatewayv2_route" "create-trip-record" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "POST /driver/trips/add"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-trips-ops-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.driver_authorizer.id
}

resource "aws_apigatewayv2_route" "driver-get-weekly-trips" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "GET /driver/trips/weekly"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-trips-ops-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.driver_authorizer.id
}

resource "aws_apigatewayv2_route" "driver-resend-emails" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "POST /driver/email"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-resend-email-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.driver_authorizer.id
}

resource "aws_apigatewayv2_route" "driver-get-passenger-profile" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "GET /driver/passengers/profile"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-user-profile-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.driver_authorizer.id
}

resource "aws_apigatewayv2_route" "driver-get-trip-analytics" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "GET /driver/passengers/trip-analytics"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-trips-analytics-apigateway-lambda-integration.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.driver_authorizer.id
}

# Public API Gateway Routes
resource "aws_apigatewayv2_route" "contact-form-resend-emails" {
  api_id             = aws_apigatewayv2_api.swift-lift-club-api-gateway.id
  route_key          = "POST /public/email"
  target             = "integrations/${aws_apigatewayv2_integration.swift-lift-club-resend-email-apigateway-lambda-integration.id}"
}