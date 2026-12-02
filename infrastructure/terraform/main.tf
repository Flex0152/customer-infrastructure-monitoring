# Unique Base Image managed by Terraform. This is used as a base for all VMs.
resource "libvirt_volume" "debian_base" {
  name = "debian-13-base-indie.qcow2"
  pool = "default"

  create = {
    content = {
      url = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
    }
  }
}

module "vms" {
  for_each = var.vms

  source = "./modules/vm"

  name             = each.key
  vcpu             = each.value.vcpu
  memory           = each.value.memory
  disk_size        = each.value.disk
  username         = var.username
  base_volume_path = libvirt_volume.debian_base.path

  ssh_public_key = trimspace(
    file(pathexpand(var.ssh_public_key))
  )
}
