locals {
  ansible_hosts = {
    for name, vm in var.vms :
    name => {
      role = vm.role
      ip   = module.vms[name].ip_address
    }
  }

  ansible_inventory = {
    all = {
      children = {
        # For the customer side.
        business_application = {
          hosts = {  
            for name, vm in local.ansible_hosts :
            name => {
              ansible_host = vm.ip
            }
            if vm.role == "business-application"
          }
        }

        # For the administration side.
        administration = {
          hosts = {
            for name, vm in local.ansible_hosts : 
            name => {
              ansible_host = vm.ip
            }
            if vm.role == "administration"
          }
        }
      }

      vars = {
        ansible_user                 = "admin"
        ansible_ssh_private_key_file = "~/.ssh/id_ed25519"
      }
    }
  }
}

resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory/hosts.yml"
  content  = yamlencode(local.ansible_inventory)
}
