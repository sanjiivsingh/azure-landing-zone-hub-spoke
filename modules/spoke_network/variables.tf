variable "vnet_name" {
  type        = string
  description = "Name of the Spoke Virtual Network."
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
  description = "CIDR block for the Spoke VNet."
  default     = "10.1.0.0/16"
}

variable "app_subnet_prefix" {
  type        = string
  description = "App subnet prefix."
  default     = "10.1.1.0/24"
}

variable "db_subnet_prefix" {
  type        = string
  description = "Database subnet prefix."
  default     = "10.1.2.0/24"
}

variable "pe_subnet_prefix" {
  type        = string
  description = "Private endpoints subnet prefix."
  default     = "10.1.3.0/24"
}

variable "firewall_private_ip" {
  type        = string
  description = "Private IP of the central Azure Firewall for UDR next-hop routing."
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
  default     = {}
}
