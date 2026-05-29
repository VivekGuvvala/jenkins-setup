# resource "azurerm_key_vault_secret" "public_subnet_id" {
#   name         = "${var.project_name}-${var.environment}-public-subnet-id"
#   value        = join(",", module.vnet.public_subnet_ids)
#   key_vault_id = var.key_vault_id
# }
data "azurerm_key_vault_secret" "public_subnet_id" {
  name = "${var.project_name}-${var.environment}-public-subnet-id"
  key_vault_id = var.key_vault_id
}

data "azurerm_key_vault_secret" "private_subnet_id" {
  name = "${var.project_name}-${var.environment}-private-subnet-id"
  key_vault_id = var.key_vault_id
}

data "azurerm_key_vault_secret" "ssh-public-key" {
  name = "ssh-public-key"
  key_vault_id = var.key_vault_id
}
data "azurerm_key_vault_secret" "ssh-private-key" {
  name = "ssh-private-key"
  key_vault_id = var.key_vault_id
}

data "azurerm_key_vault_secret" "master_sg_id" {
  name         = "${var.project_name}-${var.environment}-Master-sg-id"
  key_vault_id = var.key_vault_id
}

data "azurerm_key_vault_secret" "agent_sg_id" {
  name         = "${var.project_name}-${var.environment}-agent-sg-id"
  key_vault_id = var.key_vault_id
}