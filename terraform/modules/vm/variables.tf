variable "name" {
  description = "Prefix for resource names"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group that holds the network"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet"
  type        = string
}

variable "ssh_public_key" {
  description = "Your public SSH key"
  type        = string
}

variable "vm_size" {
  description = "Size of the virtual machine"
  default     = "Standard_B2als_v2"
}

variable "admin_username" {
  description = "Admin username for the virtual machine"
  default     = "azureadmin"
}
