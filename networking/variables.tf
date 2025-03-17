# environment variables
variable "region" {
  description = "region to create resources"
  type        = string
}

variable "project_name" {
  description = "project name"
  type        = string
}

variable "fare-calculation-function-arn" {
  type = string
}

variable "trips-table-ops-function-arn" {
  type = string
}

variable "get-user-profile-function-arn" {
  type = string
}

variable "resend-email-function-arn" {
  type = string
}

variable "trips-table-analytics-function-arn" {
  type = string
}

variable "passenger_portal_domain_name" {
  type = string
}

variable "driver_domain_name" {
  type = string

}

variable "passenger_portal_cognito_user_pool_client_id" {
  type = string
}

variable "passenger_portal_cognito_user_pool_endpoint" {
  type = string
}

# Driver cognito user pool client id
variable "driver_cognito_user_pool_client_id" {
  type = string
}

# Driver cognito user pool client endpoint
variable "driver_cognito_user_pool_endpoint" {
  type = string
}