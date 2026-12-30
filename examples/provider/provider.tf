terraform {
  required_providers {
    openwebui = {
      source  = "jacksoncurrie/openwebui"
      version = "~> 2.0"
    }
  }
}

provider "openwebui" {
  endpoint = "https://openwebui.example.com"
  token    = var.openwebui_token
}

variable "openwebui_token" {
  type        = string
  sensitive   = true
  description = "API token for the Open WebUI instance."
}
