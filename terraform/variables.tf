variable "vms" {
    description = "List of vms to be created"
    type = list(object({
        name = string
        target_node = string
        ipconfig0 = string
    }))
}