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

variable "address_space" {
  description = "Address range of the whole network"
  type        = string
  default     = "10.10.0.0/16"
}

variable "admin_ip" {
  description = "Your public IP in CIDR form, for example 203.0.113.10/32. Only this address may use SSH and Grafana."
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_ip, 0)) && endswith(var.admin_ip, "/32")
    error_message = "Use a single address, such as 203.0.113.10/32."
  }
}
