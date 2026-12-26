resource "azurerm_network_security_group" "nsgs" {
  for_each = {
    nsgs = var.nsgs
  }
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_ranges     = ["22", "80", "443", "8000-8080"]
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
# resource "azurerm_network_interface_security_group_association" "Frontend_vm_nsg_association" {
#   network_interface_id      = Frontend_vm_nsg_association.network_interface_id
#   network_security_group_id = azurerm_network_security_group.frontend_nsg.id
# }