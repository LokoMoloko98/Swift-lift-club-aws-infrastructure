module "database" {
  source       = "./database"
  project_name = var.project_name
  region       = var.region
}

module "cognito" {
  source          = "./cognito"
  user_pool_name  = "passenger-swift-lift-club-user-pool"
  project_name    = var.project_name
  region          = var.region
  lambda-role-arn = module.iam.lambda-dynamodb-role-arn
  apigateway_arn  = module.networking.apigateway_arn
  domain_name     = var.domain_name
  amplify_app_id  = module.passenger-amplify.amplify_app_id
}

module "driver-cognito" {
  source          = "./cognito"
  user_pool_name  = "driver-swift-lift-club-user-pool"
  project_name    = var.project_name
  region          = var.region
  lambda-role-arn = module.iam.lambda-dynamodb-role-arn
  apigateway_arn  = module.networking.apigateway_arn
  domain_name     = var.driver_domain_name
  amplify_app_id  = module.driver-amplify.amplify_app_id
}

module "iam" {
  source                   = "./iam"
  project_name             = var.project_name
  region                   = var.region
  trips-dynamodb-table-arn = module.database.trips-dynamodb-table-arn
  apigateway_id            = module.networking.apigateway_id
  users-dynamodb-table-arn = module.database.users-dynamodb-table-arn
}

module "networking" {
  source                                       = "./networking"
  project_name                                 = var.project_name
  region                                       = var.region
  fare-calculation-function-arn                = module.compute.fare-calculation-function-arn
  trips-table-ops-function-arn                 = module.compute.trips-table-ops-function-arn
  get-user-profile-function-arn                = module.compute.get-user-profile-function-arn
  resend-email-function-arn                    = module.compute.resend-email-function-arn
  trips-table-analytics-function-arn           = module.compute.trips-table-analytics-function-arn
  passenger_portal_domain_name                 = var.domain_name
  driver_domain_name                           = var.driver_domain_name
  passenger_portal_cognito_user_pool_client_id = module.cognito.cognito_user_pool_client_id
  passenger_portal_cognito_user_pool_endpoint  = module.cognito.cognito_user_pool_endpoint
  driver_cognito_user_pool_client_id           = module.driver-cognito.cognito_user_pool_client_id
  driver_cognito_user_pool_endpoint            = module.driver-cognito.cognito_user_pool_endpoint
}

module "compute" {
  source          = "./compute"
  region          = var.region
  project_name    = var.project_name
  lambda-role-arn = module.iam.lambda-dynamodb-role-arn
  apigateway_arn  = module.networking.apigateway_arn
}

module "passenger-amplify" {
  source                      = "./amplify"
  appname                     = "Swift-Lift-Club-Passenger-Portal"
  prefix                      = "swift-lift-club"
  project_name                = var.project_name
  region                      = var.region
  lambda-role-arn             = module.iam.lambda-dynamodb-role-arn
  apigateway_arn              = module.networking.apigateway_arn
  domain_name                 = var.domain_name
  repository_url              = var.repository_url
  amplify-service-role-arn    = module.iam.amplify-service-role-arn
  cognito_user_pool_client_id = module.cognito.cognito_user_pool_client_id
}


module "driver-amplify" {
  source                      = "./amplify"
  appname                     = "Swift-Lift-Club-Driver-Portal"
  prefix                      = "driver-swift-lift-club"
  project_name                = var.project_name
  region                      = var.region
  lambda-role-arn             = module.iam.lambda-dynamodb-role-arn
  apigateway_arn              = module.networking.apigateway_arn
  domain_name                 = var.driver_domain_name
  repository_url              = var.driver_repository_url
  amplify-service-role-arn    = module.iam.amplify-service-role-arn
  cognito_user_pool_client_id = module.driver-cognito.cognito_user_pool_client_id
}
