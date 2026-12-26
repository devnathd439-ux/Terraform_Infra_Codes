terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.0.0"
    }
  }
  #   backend "azurerm" {
  #   resource_group_name  = "project_time_machine"
  #   storage_account_name = "timemachinestorage"
  #   container_name       = "tfstate"
  #   key                 = "envs/dev/terraform.tfstate"
  # }
}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
  subscription_id = "fba5493a-5846-4b69-8d3b-87c345ce1e5d"
}