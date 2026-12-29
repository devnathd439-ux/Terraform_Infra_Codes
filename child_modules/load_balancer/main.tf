resource "azurerm_public_ip" "lb_pip" {
  name                = var.load_balancer.public_ip_name
  location            = var.load_balancer.location
  resource_group_name = var.load_balancer.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_lb" "time_machine_lb" {
  name                = var.load_balancer.name
  location            = var.load_balancer.location
  resource_group_name = var.load_balancer.resource_group_name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = var.load_balancer.frontend_ip_configuration_name
    public_ip_address_id = azurerm_public_ip.lb_pip.id
  }
}

resource "azurerm_lb_backend_address_pool" "backend_pool" {
  name            = var.load_balancer.backend_pool_name
  loadbalancer_id = azurerm_lb.time_machine_lb.id
}

resource "azurerm_network_interface_backend_address_pool_association" "nic_backend_assoc" {
  network_interface_id    = var.network_interface_id
  ip_configuration_name   = var.ip_configuration_name
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend_pool.id
}

resource "azurerm_lb_probe" "lb_probes" {
  for_each        = var.load_balancer.rules
  name            = "${each.key}-probe"
  loadbalancer_id = azurerm_lb.time_machine_lb.id
  protocol        = "Tcp"
  port            = each.value.backend_port
}

resource "azurerm_lb_rule" "lb_rules" {
  for_each                       = var.load_balancer.rules
  name                           = "${each.key}-rule"
  loadbalancer_id                = azurerm_lb.time_machine_lb.id
  protocol                       = each.value.protocol
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = var.load_balancer.frontend_ip_configuration_name
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.backend_pool.id]
  probe_id                       = azurerm_lb_probe.lb_probes[each.key].id
  disable_outbound_snat          = true
}
