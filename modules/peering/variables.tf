variable "hub_vnet_name" {
  type        = string
  description = "Name of the Hub VNet."
}

variable "hub_vnet_id" {
  type        = string
  description = "Resource ID of the Hub VNet."
}

variable "hub_resource_group_name" {
  type        = string
  description = "Resource Group of the Hub VNet."
}

variable "spoke_vnet_name" {
  type        = string
  description = "Name of the Spoke VNet."
}

variable "spoke_vnet_id" {
  type        = string
  description = "Resource ID of the Spoke VNet."
}

variable "spoke_resource_group_name" {
  type        = string
  description = "Resource Group of the Spoke VNet."
}

variable "allow_gateway_transit" {
  type        = bool
  description = "Allow Hub gateway transit."
  default     = false
}

variable "use_remote_gateways" {
  type        = bool
  description = "Use Hub remote gateways from Spoke."
  default     = false
}
