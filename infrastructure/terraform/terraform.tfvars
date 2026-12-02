# Initialization VMs
vms = {
  "webserver-01" = {
    role   = "business-application"
    vcpu   = 2
    memory = 2048
    disk   = 20
  },
  "monitoring-01" = {
    role    = "administration"
    vcpu    = 2
    memory  = 2048
    disk    = 20 
  }
}
