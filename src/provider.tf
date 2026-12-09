provider "azurerm" {
  features {}
  subscription_id = local.azure_subscription_id

  # Since azurerm 5.0 no Resource Providers are registered by default.
  # Microsoft.Storage is needed for the Storage Account; Microsoft.Resources
  # (Resource Group) and Microsoft.Authorization (Role Assignment) are
  # registered by default in every Azure subscription.
  resource_providers_to_register = ["Microsoft.Storage"]
}
provider "azuread" {}
provider "aws" {
  region                   = local.aws_region
  shared_config_files      = ["~/.aws/config"]
  shared_credentials_files = ["~/.aws/credentials"]
}
provider "google" {
  project = local.gcp_project_id
}
provider "random" {}
