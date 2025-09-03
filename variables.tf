
variable "location" {
  type = string
  description = "Location of resource group"
}

variable "resource_group_name" {
  type = string
  description = "value of resource group name"
  
}

variable "Vnet_name" {
  type = string
  description = "Name of Virtual network"
}

variable "VNET_IP"{
  type = list(string)
  description = "value of Main VNET IP address"
}


variable "Subnet_name" {
  type = string
}

variable "Subnet_IP" {
  type = set(string)
}

