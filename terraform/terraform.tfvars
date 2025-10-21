vms = [
    {
        ipconfig0 = "ip=10.10.3.241/24,gw=10.10.3.11"
        name = "k8s-master"
        target_node = "l3631"
    },
    {
        ipconfig0 = "ip=10.10.3.242/24,gw=10.10.3.11"
        name = "k8s-node1"
        target_node = "l3631"
    },
    {
        ipconfig0 = "ip=10.10.3.243/24,gw=10.10.3.11"
        name = "k8s-node2"
        target_node = "l3632"
    },
    {
        ipconfig0 = "ip=10.10.3.244/24,gw=10.10.3.11"
        name = "pg"
        target_node = "l3632"
    },
]