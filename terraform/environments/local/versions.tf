terraform {
  required_version = ">= 1.10"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.7"
    }
  }
}

# Terraform talks to Docker on Dev-VM over SSH
provider "docker" {
  host = "ssh://${var.vm_user}@${var.vm_ip}:22"
}
