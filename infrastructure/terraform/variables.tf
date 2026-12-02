# Declaration of variables for the Terraform configuration

variable "ssh_public_key" {
  description = "path for ssh public key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "username" {
  description = "Username for the virtual machine"
  type        = string
  default     = "admin"
}

variable "vms" {
  description = "Virtual machines for the entire setup. A map expects a collection."

  type = map(object({
    role   = string
    vcpu   = number
    memory = number
    disk   = number
  }))
}