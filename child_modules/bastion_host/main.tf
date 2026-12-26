resource "azurerm_bastion_host" "bastionhost" {
  name                = "timemachine_bastionhost"
  location            = "centralindia"
  resource_group_name = "project_time_machine"

  ip_configuration {
    name                 = "bastion-ipcfg"
    subnet_id            = "/subscriptions/fba5493a-5846-4b69-8d3b-87c345ce1e5d/resourceGroups/project_time_machine/providers/Microsoft.Network/virtualNetworks/Hub_vnet/subnets/AzureBastionSubnet"
    public_ip_address_id = "/subscriptions/fba5493a-5846-4b69-8d3b-87c345ce1e5d/resourceGroups/project_time_machine/providers/Microsoft.Network/publicIPAddresses/bastionhost-pip"
  }
}