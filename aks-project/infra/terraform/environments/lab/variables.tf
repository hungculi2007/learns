
variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "West US 2"
}

variable "resource_group_name" {
  type    = string
  default = "rg-aks-lab"
}

variable "vnet_name" {
  type    = string
  default = "vnet-aks-lab"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.20.0.0/16"]
}

variable "aks_subnet_name" {
  type    = string
  default = "snet-aks"
}

variable "aks_subnet_prefix" {
  type    = list(string)
  default = ["10.20.0.0/22"]
}

variable "identity_name" {
  type    = string
  default = "id-aks-lab"
}
