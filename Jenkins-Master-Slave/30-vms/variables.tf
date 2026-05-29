variable "master_vm" {
  default = "master-vm"
}
variable "agent_vm" {
  default = "agent-vm"
}


variable "resource_group_name" {
  default = "jenkins-setup"
}

variable "location" {
  default = "Central India"
}


variable "admin_username" {
  default = "azureuser"
}

variable "key_vault_id" {
  default = "/subscriptions/0b59622c-ba63-4f0e-83c1-a7b22c0c720b/resourceGroups/jenkins-setup/providers/Microsoft.KeyVault/vaults/Jenkins-setup"
}

variable "project_name" {
  default = "adl"
}

variable "environment" {
  default = "dev"
}
variable "public_ip_required" {
  default = true
}

# variable "ssh-public-key" {
# default = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQC9A4ZWK6D7ie7AguVQxCPnuN7sI7FCmR3oz8x3nBkYuqxbS+Bd0rB0XHCtiuDNlItpvxnKCRzT/tBBh8hEMi0/1UtZBSiXBWA7s9UIqMAhMIswhhqHEjZEFhBOcWZAbZWNHi81c3e6Brx1R+FszrUYJcyqJ3kFyn5R9hk//qZWCHTQuW043yUTViQoLl92moC21KOPx+K65ptvsxpdz7E27KtXf3tjZ5pSp56VhZQGBLmOShADpNA4fj1+zFy5RgFH829sQHuCJ0XLHjVUTcpTIFHZh0gIoGWnluMWzmB3WJ95og8ZnOoGP5OgGUdf1XXb21YIiHatA7WUkfbpVHAuGF+qZ6FIHpYPH5xF5gHmDbXkkAMaOrjmRT54ZYxpLIouHQDQrGX/s9oerEcQXPZwD0UaiMGs++2lgWRPgL/AiP9Uo7wh1nVsE+pDvHTQ7O7HAij8UkGdoQmymwX87Gc6bqn4fACdcWLoI2TiwUwCjcQtOBCJQ6fzhfrG2fXmanmlp+hsoJ6qWdLORfRWhnFhsOLN6SklzyoBxCS5x+eYvitI40LN7JYDPBnjGMi1x0zxRoRNEpcxybGKWJ1Yrabc1kdz1U9hH3QZy8CfBgJAJvS7B3u+ZjKZ8+UBQPuqI6JNpGxjy6VHNW+1RjbWs9zG8/DlUGKyPiWVv0nBNNX7sw== vivek@DharaniPC"
# }
variable "ssh_private_key_path" {
  description = "Absolute path to your SSH private key (used for provisioner connections)"
  type        = string
  default     = "~/.ssh/id_rsa"
}
