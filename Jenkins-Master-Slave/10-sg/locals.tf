locals {
  common_name_suffix = "${var.project_name}-${var.environment}"
  vnet_id = data.azurerm_key_vault_secret.vnet_id.value
}