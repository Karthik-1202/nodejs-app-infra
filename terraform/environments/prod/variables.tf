variable "name" {
  description = "Prefix for resource names"
  type        = string
  default     = "nodejs-app-prod"
}

variable "location" {
  description = "Azure region. Change it here if MySQL is not available in Central India."
  type        = string
  default     = "centralindia"
}

variable "admin_ip" {
  description = "Your public IP in CIDR form, for example 203.0.113.10/32"
  type        = string
}

variable "admin_username" {
  type        = string
  description = "Admin username for the Azure VM"
  
}

variable "vm_size" {
  type        = string
  description = "Azure VM size for the monitoring node"
  
}

variable "ssh_public_key" {
  description = "Your SSH public key for accessing the VM"
  type        = string
}