variable "resource_group_name" {
  default = "jenkins-setup"
}

variable "location" {
  default = "Central India"
}

variable "vnet_cidr" {
    default = "10.0.0.0/16"
}
variable "project_name" {
    default = "adl"
}
variable "environment" {
    default = "dev"    
}

variable "vnet_tags" {
    default = {
        Purpose = "adl-dev"
        DontDelete = "true"
    }
}
variable "public_subnet_cidrs" {
    default = ["10.0.1.0/24"]
}
variable "private_subnet_cidrs" {
    default = ["10.0.11.0/24"]
}

variable "key_vault_id" {
  default = "/subscriptions/0b59622c-ba63-4f0e-83c1-a7b22c0c720b/resourceGroups/jenkins-setup/providers/Microsoft.KeyVault/vaults/Jenkins-setup"
}