locals {
public_subnet_id = data.azurerm_key_vault_secret.public_subnet_id.value
private_subnet_id = data.azurerm_key_vault_secret.public_subnet_id.value
ssh_public_key = data.azurerm_key_vault_secret.ssh-public-key.value
ssh_private_key = data.azurerm_key_vault_secret.ssh-private-key.value
master_sg_id = data.azurerm_key_vault_secret.master_sg_id.value
agent_sg_id = data.azurerm_key_vault_secret.agent_sg_id.value
}