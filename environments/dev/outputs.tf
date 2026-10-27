output "hub_vnet_id" {
  description = "The ID of the Hub VNet."
  value       = module.hub.vnet_id
}

output "spoke_vnet_id" {
  description = "The ID of the Spoke VNet."
  value       = module.spoke.vnet_id
}

output "firewall_private_ip" {
  description = "Private IP of the central Azure Firewall."
  value       = module.hub.firewall_private_ip
}
