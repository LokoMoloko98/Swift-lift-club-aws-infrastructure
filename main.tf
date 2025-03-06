module "database" {
  source       = "./database"
  project_name = var.project_name
  region       = var.region
}

module "cognito" {
  source                   = "./cognito"
  project_name             = var.project_name
  region                   = var.region
  lambda-role-arn          = module.iam.lambda-dynamodb-role-arn
  apigateway_arn           = module.networking.apigateway_arn
  domain_name              = var.domain_name
  amplify_app_id           = module.amplify.amplify_app_id
  driver_domain_name       = var.driver_domain_name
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
  source                        = "./networking"
  project_name                  = var.project_name
  region                        = var.region
  fare-calculation-function-arn = module.compute.fare-calculation-function-arn
  trips-table-ops-function-arn  = module.compute.trips-table-ops-function-arn
  get-user-profile-function-arn = module.compute.get-user-profile-function-arn
  domain_name                   = var.domain_name
  cognito_user_pool_client_id   = module.cognito.cognito_user_pool_client_id
  cognito_user_pool_endpoint    = module.cognito.cognito_user_pool_endpoint
}

module "compute" {
  source                    = "./compute"
  region                    = var.region
  project_name              = var.project_name
  lambda-role-arn           = module.iam.lambda-dynamodb-role-arn
  apigateway_arn            = module.networking.apigateway_arn
}

module "amplify" {
  source = "./amplify"
  project_name             = var.project_name
  region                   = var.region
  lambda-role-arn          = module.iam.lambda-dynamodb-role-arn
  apigateway_arn           = module.networking.apigateway_arn
  domain_name              = var.domain_name
  repository_url           = var.repository_url
  amplify-service-role-arn = module.iam.amplify-service-role-arn
  cognito_user_pool_client_id = module.cognito.cognito_user_pool_client_id
}

module "driver-app-amplify" {
  source = "./amplify"
  project_name             = var.project_name
  region                   = var.region
  lambda-role-arn          = module.iam.lambda-dynamodb-role-arn
  apigateway_arn           = module.networking.apigateway_arn
  domain_name              = var.driver_domain_name
  repository_url           = "https://github.com/LokoMoloko98/swift-lift-club-driver-portal.git"
  amplify-service-role-arn = module.iam.amplify-service-role-arn
  cognito_user_pool_client_id = module.cognito.swift_lift_club_driver_pool_client_id
}