resource "azurerm_virtual_network_peering" "power_unit" {
  name                      = "peer1to2"
  resource_group_name       = "project_time_machine"
  virtual_network_name      = "Hub_vnet"
  remote_virtual_network_id = "/subscriptions/fba5493a-5846-4b69-8d3b-87c345ce1e5d/resourceGroups/project_time_machine/providers/Microsoft.Network/virtualNetworks/power_unit"
}
resource "azurerm_virtual_network_peering" "Hub_vnet" {
  name                      = "peer2to1"
  resource_group_name       = "project_time_machine"
  virtual_network_name      = "power_unit"
  remote_virtual_network_id = "/subscriptions/fba5493a-5846-4b69-8d3b-87c345ce1e5d/resourceGroups/project_time_machine/providers/Microsoft.Network/virtualNetworks/Hub_vnet"
}