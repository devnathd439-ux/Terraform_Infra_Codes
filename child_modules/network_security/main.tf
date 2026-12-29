resource "azurerm_network_security_group" "nsgs" {
  for_each = {
    nsgs = var.nsgs
  }
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  #Inbound_Rule
  security_rule {
    name                       = "Allow-Inbound"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_ranges    = ["22", "80", "443", "8000-8080"]
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
  #Outbound_Rule
  security_rule {
    name                       = "Allow-Outbound"
    priority                   = 100
    direction                  = "Outbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
resource "azurerm_network_interface_security_group_association" "Frontend_vm_nsg_association" {
  depends_on                = [azurerm_network_security_group.nsgs]
  network_interface_id      = var.Frontend_vm_nsg_association.network_interface_id
  network_security_group_id = var.Frontend_vm_nsg_association.network_security_group_id
}