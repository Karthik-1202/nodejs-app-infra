variable "vm_ip" {
  description = "IP address of Dev-VM"
  type        = string
}

variable "vm_user" {
  description = "Username on Dev-VM"
  type        = string
}

variable "port" {
  description = "Port that the test page uses on Dev-VM"
  type        = number
  default     = 8080
}
