resource "azurerm_key_vault_secret" "vnet_id" {
  name         = "${var.project_name}-${var.environment}-vnet-id"
  value        = module.vnet.vnet_id
  key_vault_id = var.key_vault_id
}

resource "azurerm_key_vault_secret" "public_subnet_id" {
  name         = "${var.project_name}-${var.environment}-public-subnet-id"
  value        = join(",", module.vnet.public_subnet_ids)
  key_vault_id = var.key_vault_id
}

resource "azurerm_key_vault_secret" "private_subnet_id" {
  name         = "${var.project_name}-${var.environment}-private-subnet-id"
  value        = join(",", module.vnet.private_subnet_ids)
  key_vault_id = var.key_vault_id
}
