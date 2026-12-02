resource "libvirt_volume" "disk" {
  name     = "${var.name}.qcow2"
  pool     = var.storage_pool
  capacity = var.disk_size * 1024 * 1024 * 1024

  target = {
    format = {
      type = "qcow2"
    }
  }

  backing_store = {
    path = var.base_volume_path
    format = {
      type = "qcow2"
    }
  }
}

resource "libvirt_cloudinit_disk" "init" {
  name = "${var.name}-init"

  user_data = templatefile(
    "${path.module}/cloud-init/user-data.yaml",
    {
      ssh_public_key = var.ssh_public_key,
      username       = var.username
    }
  )

  meta_data = yamlencode({
    instance-id    = var.name
    local-hostname = var.name
  })
}

resource "libvirt_volume" "init_iso" {
  name = "${var.name}-init.iso"
  pool = var.storage_pool

  create = {
    content = {
      url = libvirt_cloudinit_disk.init.path
    }
  }
}

resource "libvirt_domain" "vm" {
  name        = var.name
  type        = "kvm"
  running     = true
  memory      = var.memory
  memory_unit = "MiB"
  vcpu        = var.vcpu

  os = {
    type    = "hvm"
    arch    = "x86_64"
    machine = "q35"
  }

  devices = {
    disks = [
      {
        device = "disk"

        source = {
          file = {
            file = libvirt_volume.disk.path
          }
        }

        target = {
          dev = "vda"
          bus = "virtio"
        }

        driver = {
          name = "qemu"
          type = "qcow2"
        }
      },
      {
        device = "cdrom"

        source = {
          file = {
            file = libvirt_volume.init_iso.path
          }
        }

        target = {
          dev = "sda"
          bus = "sata"
        }
      }
    ]

    interfaces = [
      {
        type = "network"

        source = {
          network = {
            network = var.network
          }
        }

        model = {
          type = "virtio"
        }

        wait_for_ip = {
          timeout = 300
          source  = "lease"
        }
      }
    ]

    serials = [
      {
        type = "pty"
        target = {
          port = 0
        }
      }
    ]

    consoles = [
      {
        type = "pty"
        target = {
          type = "serial"
          port = 0
        }
      }
    ]
  }
}

data "libvirt_domain_interface_addresses" "vm" {
  domain = libvirt_domain.vm.name
  source = "lease"

  depends_on = [
    libvirt_domain.vm
  ]
}
