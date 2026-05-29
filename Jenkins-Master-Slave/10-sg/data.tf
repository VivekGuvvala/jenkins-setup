
data "azurerm_key_vault_secret" "vnet_id" {
  name         = "${var.project_name}-${var.environment}-vnet-id"
  key_vault_id = var.key_vault_id
}