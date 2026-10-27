variable "vnet_name" {
  type        = string
  description = "Name of the Hub Virtual Network."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group name."
}

variable "address_space" {
  type        = string
  description = "CIDR block for the Hub VNet."
  default     = "10.0.0.0/16"
}

variable "firewall_subnet_prefix" {
  type        = string
  description = "Subnet prefix for AzureFirewallSubnet (min /26)."
  default     = "10.0.1.0/26"
}

variable "bastion_subnet_prefix" {
  type        = string
  description = "Subnet prefix for AzureBastionSubnet (min /26)."
  default     = "10.0.2.0/26"
}

variable "gateway_subnet_prefix" {
  type        = string
  description = "Subnet prefix for GatewaySubnet (min /27)."
  default     = "10.0.3.0/24"
}

variable "management_subnet_prefix" {
  type        = string
  description = "Subnet prefix for management workloads."
  default     = "10.0.4.0/24"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
  default     = {}
}
