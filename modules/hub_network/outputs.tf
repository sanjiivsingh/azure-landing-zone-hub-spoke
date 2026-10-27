output "vnet_id" {
  description = "The ID of the Hub Virtual Network."
  value       = azurerm_virtual_network.hub.id
}

output "vnet_name" {
  description = "The name of the Hub Virtual Network."
  value       = azurerm_virtual_network.hub.name
}

output "firewall_private_ip" {
  description = "The private IP address of Azure Firewall for next-hop routing."
  value       = azurerm_firewall.hub.ip_configuration[0].private_ip_address
}

output "firewall_id" {
  description = "The Resource ID of Azure Firewall."
  value       = azurerm_firewall.hub.id
}
