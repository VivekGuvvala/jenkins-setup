module "vnet" {
    source = "../../v-net-module"
    # source = ""
    vnet_cidr = var.vnet_cidr
    project_name = var.project_name
    environment = var.environment
    vnet_tags = var.vnet_tags
    public_subnet_cidrs = var.public_subnet_cidrs
    private_subnet_cidrs = var.private_subnet_cidrs
    location = var.location
}




# resource "azurerm_resource_group" "main" {
#   name     = var.resource_group_name
#   location = var.location
# }

# resource "azurerm_virtual_network" "main" {
#   name                = "${var.vnet}-vnet"
#   address_space       = var.address_space
#   location            = azurerm_resource_group.main.location
#   resource_group_name = azurerm_resource_group.main.name
# }

# resource "azurerm_subnet" "private" {
#   name                 = var.subnet_name
#   resource_group_name  = azurerm_resource_group.main.name
#   virtual_network_name = azurerm_virtual_network.main.name
#   address_prefixes     = var.address_prefixes
# }

# # resource "azurerm_public_ip" "main" {
# #   name                = "${var.vm_name}-publicip"
# #   location            = azurerm_resource_group.main.location
# #   resource_group_name = azurerm_resource_group.main.name

# #   allocation_method = "Static"
# # }
