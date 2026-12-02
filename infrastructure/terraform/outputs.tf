output "virtual_machines" {
  description = "Overview of all virtual machines created by this module."

  value = {
    for name, vm in module.vms :
    name => {
      name      = vm.name
      ip_addr   = vm.ip_address
      domain_id = vm.domain_id
      disk_path = vm.disk_path
    }
  }
}
