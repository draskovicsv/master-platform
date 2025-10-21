terraform {
    required_providers {
        proxmox = {
            source = "Telmate/proxmox"
            version = "3.0.2-rc04"
        }
    }
}

provider "proxmox" {
    pm_api_url = ""
    pm_user = ""
    pm_password = ""
    pm_tls_insecure = true
}

resource "proxmox_vm_qemu" "vms" {
    for_each = { for vm in var.vms : vm.name => vm }
    name = each.value.name
    target_node = each.value.target_node
    clone = "ubuntu-cloudinit"
    full_clone = true
    scsihw = "virtio-scsi-pci"

    disks {
        ide {
            ide2 {
                cloudinit {
                    storage = "seagate-vms-lvm"
                }
            }
        }

        scsi {
            scsi0 {
                disk {
                    storage = "seagate-vms-lvm"
                    size = "32G"
                    replicate = "true"
                    discard = "true"
                }
            }
        }
    }
    
    cpu {
        sockets = 1
        cores = 2
    }
    memory = 4096

    network {
        id = 0
        bridge = "vmbr0"
        firewall = "false"
        model = "virtio"
    }

    os_type = "cloud_init"
    ciuser = "vukadin"
    cipassword = "vukadin"
    sshkeys = ""
    ipconfig0 = each.value.ipconfig0
    nameserver = "8.8.8.8 1.1.1.1"
}