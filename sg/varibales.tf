variable "location" {
  type = string
}

variable "resource_group_name" {
  default = "jenkins-setup"
}

variable "project_name" {
    type = string
}

variable "environment" {
    type = string    
}


variable "sg_name" {
  type        = string
}
variable "sg_tags" {
    type = map
    default = {}
}