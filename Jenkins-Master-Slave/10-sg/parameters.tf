resource "azurerm_key_vault_secret" "sg_id" {
  count = length(var.sg_names)
  name = "${var.project_name}-${var.environment}-${var.sg_names[count.index]}-sg-id"
  value = module.sg[count.index].sg_id
  key_vault_id = var.key_vault_id
}