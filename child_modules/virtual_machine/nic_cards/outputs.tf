output "nic_ids" {
  description = "Map of active NIC keys to their resource IDs"
  value       = { for k, nic in azurerm_network_interface.nic_cards : k => nic.id }
}

output "nic_ip_config_names" {
  description = "Map of active NIC keys to their primary IP configuration names"
  value       = { for k, nic in azurerm_network_interface.nic_cards : k => nic.ip_configuration[0].name }
}
