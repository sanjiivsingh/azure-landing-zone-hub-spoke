variable "location" {
  type        = string
  description = "Azure region for deployments."
  default     = "eastus2"
}

variable "hub_resource_group_name" {
  type        = string
  description = "Resource Group for Hub network."
  default     = "rg-corp-hub-dev"
}

variable "spoke_resource_group_name" {
  type        = string
  description = "Resource Group for Workload Spoke network."
  default     = "rg-corp-spoke-dev"
}

variable "hub_vnet_name" {
  type        = string
  description = "Name of the Hub VNet."
  default     = "vnet-corp-hub-dev"
}

variable "spoke_vnet_name" {
  type        = string
  description = "Name of the Spoke VNet."
  default     = "vnet-corp-spoke-dev"
}

variable "hub_address_space" {
  type        = string
  description = "CIDR block for the Hub VNet."
  default     = "10.0.0.0/16"
}

variable "spoke_address_space" {
  type        = string
  description = "CIDR block for the Spoke VNet."
  default     = "10.1.0.0/16"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
  default = {
    Environment = "dev"
    Project     = "HubAndSpokeLandingZone"
    ManagedBy   = "Terraform"
  }
}
