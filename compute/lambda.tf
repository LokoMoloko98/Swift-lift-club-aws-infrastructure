resource "aws_lambda_function" "fare_calculation" {
  s3_bucket = "mea-munera-lambda"
  #swift-lift-fare-calculation-1.0.7.zip is the initializing version, the version in production will be dictated by the CI/CD pipeline
  s3_key        = "swift-lift-fare-calculation/swift-lift-fare-calculation-1.0.19.zip"
  function_name = "swift-lift-fare-calculation"
  role          = var.lambda-role-arn
  handler       = "swift-lift-fare-calculation.lambda_handler"
  timeout       = 90
  runtime       = "python3.12"

  environment {
    variables = {
      Name        = "${var.project_name}-Lambda Function"
      Environment = "production"
      Costs       = "${var.project_name}"
    }
  }
}

resource "aws_lambda_function" "trips_table_ops" {
  s3_bucket = "mea-munera-lambda"
  #swift-lift-trips-table-ops-1.0.0.zip is the initializing version, the version in production will be dictated by the CI/CD pipeline
  s3_key        = "swift-lift-trips-table-ops/swift-lift-trips-table-ops-1.0.19.zip"
  function_name = "swift-lift-trips-table-ops"
  role          = var.lambda-role-arn
  handler       = "swift-lift-trips-table-ops.lambda_handler"
  timeout       = 90
  runtime       = "python3.12"

  environment {
    variables = {
      Name        = "${var.project_name}-Lambda-swift-lift-trips-table-ops"
      Environment = "production"
      Costs       = "${var.project_name}"
    }
  }
}

resource "aws_lambda_function" "get_user_profile" {
  s3_bucket = "mea-munera-lambda"
  #swift-lift-trips-user-profile-1.0.0.zip is the initializing version, the version in production will be dictated by the CI/CD pipeline
  s3_key        = "swift-lift-user-profile/swift-lift-user-profile-1.0.0.zip"
  function_name = "swift-lift-user-profile"
  role          = var.lambda-role-arn
  handler       = "swift-lift-user-profile.lambda_handler"
  timeout       = 90
  runtime       = "python3.12"

  environment {
    variables = {
      Name        = "${var.project_name}-Lambda-swift-lift-user-profile"
      Environment = "production"
      Costs       = "${var.project_name}"
    }
  }
}

resource "aws_lambda_function" "resend_email" {
  s3_bucket     = "mea-munera-lambda"
  s3_key        = "swift-lift-resend-email/swift-lift-resend-email-1.0.1.zip"
  function_name = "swift-lift-resend-email"
  role          = var.lambda-role-arn
  handler       = "swift-lift-resend-email.lambda_handler"
  timeout       = 90
  runtime       = "python3.12"

  layers = [
    "arn:aws:lambda:${var.region}:770693421928:layer:Klayers-p312-requests:12",
    "arn:aws:lambda:${var.region}:770693421928:layer:Klayers-p312-jinja2:6"
  ]

  environment {
    variables = {
      Name           = "${var.project_name}-resend-email"
      Environment    = "production"
      Costs          = "${var.project_name}"
      RESEND_API_KEY = data.aws_ssm_parameter.resend_api_key.value
    }
  }
}

resource "aws_lambda_function" "trips_analytics" {
  s3_bucket     = "mea-munera-lambda"
  s3_key        = "swift-lift-analysis/swift-lift-analysis-1.0.1.zip"
  function_name = "swift-lift-analysis"
  role          = var.lambda-role-arn
  handler       = "swift-lift-analysis.lambda_handler"
  timeout       = 90
  runtime       = "python3.12"

  layers = [
    "arn:aws:lambda:${var.region}:770693421928:layer:Klayers-p312-requests:12",
  ]

  environment {
    variables = {
      Name           = "${var.project_name}-swift-lift-analysis"
      Environment    = "production"
      Costs          = "${var.project_name}"
    }
  }
}

data "aws_ssm_parameter" "resend_api_key" {
  name            = "RESEND_API_KEY"
  with_decryption = true
}
