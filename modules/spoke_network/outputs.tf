output "vnet_id" {
  description = "The ID of the Spoke Virtual Network."
  value       = azurerm_virtual_network.spoke.id
}

output "vnet_name" {
  description = "The name of the Spoke Virtual Network."
  value       = azurerm_virtual_network.spoke.name
}

output "app_subnet_id" {
  description = "The ID of the App subnet."
  value       = azurerm_subnet.app.id
}

output "db_subnet_id" {
  description = "The ID of the Database subnet."
  value       = azurerm_subnet.db.id
}

output "pe_subnet_id" {
  description = "The ID of the Private Endpoints subnet."
  value       = azurerm_subnet.private_endpoints.id
}
