
output "resource_group_name" {
  value = azurerm_resource_group.aks.name
}

output "vnet_id" {
  value = azurerm_virtual_network.aks.id
}

output "vnet_address_space" {
  value = azurerm_virtual_network.aks.address_space
}

output "aks_subnet_id" {
  value = azurerm_subnet.aks.id
}

output "managed_identity_id" {
  value = azurerm_user_assigned_identity.aks.id
}

output "managed_identity_principal_id" {
  value = azurerm_user_assigned_identity.aks.principal_id
}
