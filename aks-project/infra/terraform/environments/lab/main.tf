
# ----------------------------------
# 1. Resource Group
# ----------------------------------

resource "azurerm_resource_group" "aks" {
  name     = var.resource_group_name
  location = var.location
}

# ----------------------------------
# 2. Virtual Network
# ----------------------------------

resource "azurerm_virtual_network" "aks" {
  name                = var.vnet_name
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name

  address_space = var.vnet_address_space
}

# ----------------------------------
# 3. AKS Subnet
# ----------------------------------

resource "azurerm_subnet" "aks" {
  name                 = var.aks_subnet_name
  resource_group_name  = azurerm_resource_group.aks.name
  virtual_network_name = azurerm_virtual_network.aks.name

  address_prefixes = var.aks_subnet_prefix
}

# ----------------------------------
# 4. User Assigned Managed Identity
# ----------------------------------

resource "azurerm_user_assigned_identity" "aks" {
  name                = var.identity_name
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
}

# ----------------------------------
# 5. Network Contributor Role
# ----------------------------------

resource "azurerm_role_assignment" "aks_network" {
  scope                = azurerm_subnet.aks.id
  role_definition_name = "Network Contributor"

  principal_id = azurerm_user_assigned_identity.aks.principal_id

  skip_service_principal_aad_check = true
}
