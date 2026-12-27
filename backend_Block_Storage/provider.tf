terraform {
  backend "azurerm" {
    resource_group_name  = "project_time_machine"
    storage_account_name = "tmstorage1"
    container_name       = "timemachinecontainer"
    key                 = "envs/dev/terraform.timemachinecontainer"
  }
}