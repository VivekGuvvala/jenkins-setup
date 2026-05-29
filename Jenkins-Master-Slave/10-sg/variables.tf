variable "project_name" {
    default = "adl"
}

variable "environment" {
    default = "dev"
}
variable "sg_names" {
    default = [
        "Master", "agent"
    ]
}
variable "resource_group_name" {
  default = "jenkins-setup"
}

variable "location" {
  default = "Central India"
}
variable "key_vault_id" {
  default = "/subscriptions/0b59622c-ba63-4f0e-83c1-a7b22c0c720b/resourceGroups/jenkins-setup/providers/Microsoft.KeyVault/vaults/Jenkins-setup"
}