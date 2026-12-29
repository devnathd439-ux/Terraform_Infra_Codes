output "lb_public_ip" {
  description = "Public IP address of the Azure Load Balancer"
  value       = azurerm_public_ip.lb_pip.ip_address
}

output "lb_id" {
  description = "Resource ID of the Azure Load Balancer"
  value       = azurerm_lb.time_machine_lb.id
}
