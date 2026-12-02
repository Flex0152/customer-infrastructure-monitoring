output "name" {
  description = "Name der virtuellen Maschine"
  value       = libvirt_domain.vm.name
}

output "disk_path" {
  description = "Pfad zur virtuellen Festplatte"
  value       = libvirt_volume.disk.path
}

output "domain_id" {
  description = "Libvirt Domain ID"
  value       = libvirt_domain.vm.id
}

output "ip_address" {
  description = "IPv4-Adresse der VM"

  value = data.libvirt_domain_interface_addresses.vm.interfaces[0].addrs[0].addr
}