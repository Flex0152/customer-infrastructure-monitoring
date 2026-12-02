variable "name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "vcpu" {
  description = "Number of virtual CPUs"
  type        = number
  default     = 2
}

variable "memory" {
  description = "RAM in MiB"
  type        = number
  default     = 2048
}

variable "disk_size" {
  description = "Disk size in GiB"
  type        = number
  default     = 20
}

variable "base_volume_path" {
  description = "Path to the QCOW2 base image"
  type        = string
}

variable "username" {
  description = "Username for the virtual machine"
  type        = string
}

variable "ssh_public_key" {
  description = "Public SSH key"
  type        = string
}

variable "network" {
  description = "Name of the libvirt network"
  type        = string
  default     = "default"
}

variable "storage_pool" {
  description = "Name of the libvirt storage pool"
  type        = string
  default     = "default"
}
