variable "location" {
  type = string
}

variable "resource_group_name" {
  default = "jenkins-setup"
}

variable "vnet_cidr" {
  type = string
  description = "please provide V-NET cidr"
}
variable "vnet_tags" {
    type = map
    default = {  }
}

variable "public_subnet_cidrs" {
    type = list
}

variable "private_subnet_cidrs" {
    type = list
}
variable "public_ip_tags" {
    type = map
    default = {  }
}

variable "project_name" {
    type = string
}

variable "environment" {
    type = string    
}