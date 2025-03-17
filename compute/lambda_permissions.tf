resource "aws_lambda_permission" "lambda_apigateway_permission_fare_calculation" {
  statement_id  = "apigateway-invoke-permissions"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.fare_calculation.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${var.apigateway_arn}/*/*/*"
}

resource "aws_lambda_permission" "lambda_apigateway_permission_trips_table_ops" {
  statement_id  = "apigateway-invoke-permissions"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.trips_table_ops.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${var.apigateway_arn}/*/*/*"
}

resource "aws_lambda_permission" "lambda_apigateway_permission_user_profile" {
  statement_id  = "apigateway-invoke-permissions"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.get_user_profile.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${var.apigateway_arn}/*/*/*"
}

resource "aws_lambda_permission" "lambda_apigateway_permission_resend_email" {
  statement_id  = "apigateway-invoke-permissions"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.resend_email.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${var.apigateway_arn}/*/*/*"
}

resource "aws_lambda_permission" "lambda_apigateway_permission_trips_table_analytics" {
  statement_id  = "apigateway-invoke-permissions"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.trips_analytics.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${var.apigateway_arn}/*/*/*"
}