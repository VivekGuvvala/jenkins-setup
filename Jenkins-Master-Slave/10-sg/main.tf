module "sg" {
  count = length(var.sg_names)
  source = "../../sg"
  project_name = var.project_name
  environment = var.environment
  sg_name = var.sg_names[count.index]
  location = var.location
}





# # resource "azurerm_network_security_group" "main" {
# #   name                = "${var.security_group}-nsg"
# #   location            = azurerm_resource_group.main.location
# #   resource_group_name = azurerm_resource_group.main.name

# #   security_rule {
# #     name                       = "SSH"
# #     priority                   = 100
# #     direction                  = "Outbound"
# #     access                     = "Allow"
# #     protocol                   = "-1"
# #     source_port_range          = "0"
# #     destination_port_range     = "0"
# #     source_address_prefix      = "*"
# #     destination_address_prefix = "*"
# #   }
# # }

# resource "azurerm_network_security_group" "Jenkins_Master" {
#   name                = "${var.security_group_0}-nsg"
#   location            = var.location
#   resource_group_name = var.resource_group_name

#   security_rule {
#     name                       = "AllowAllOutbound"
#     priority                   = 100
#     direction                  = "Outbound"
#     access                     = "Allow"
#     protocol                   = "*"
#     source_port_range          = "*"
#     destination_port_range     = "*"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }
# }

# resource "azurerm_network_security_group" "Jenkins_Slave" {
#   name                = "${var.security_group_1}-nsg"
#   location            = var.location
#   resource_group_name = var.resource_group_name

#   security_rule {
#     name                       = "AllowAllOutbound"
#     priority                   = 100
#     direction                  = "Outbound"
#     access                     = "Allow"
#     protocol                   = "*"
#     source_port_range          = "*"
#     destination_port_range     = "*"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }
# }