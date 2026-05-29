output "vnet_id" {
    value = module.vnet.vnet_id
}

# output "azs" {
#   value = data.aws_availability_zones.available.names
# }

output "public_subnet_ids" {
    value = module.vnet.public_subnet_ids
}

output "private_subnet_ids" {
    value = module.vnet.private_subnet_ids
}
