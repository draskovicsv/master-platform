echo "KRECEMO"
date +%T
cd terraform
terraform apply -auto-approve
echo "TERRAFORM GOTOVO"
date +%T
cd ../ansible
ansible-playbook -i inventory.ini k8s_all_setup_k8s.yml
echo "k8s_all_setup_k8s GOTOVO"
date +%T
ansible-playbook -i inventory.ini k8s_master_init.yml
echo "k8s_master_init GOTOVO"
date +%T
ansible-playbook -i inventory.ini k8s_nodes.yml
echo "k8s_nodes_join GOTOVO"
date +%T
echo "k8s_master_ingress_and_deploy POCINJE"
date +%T
ansible-playbook -i inventory.ini k8s_master_ingress_and_deploy.yml
echo "k8s_master_ingress_and_deploy GOTOVO"
date +%T
ansible-playbook -i inventory.ini k8s_all_setup_node_exporter.yml
echo "k8s_all_setup_node_exporter GOTOVO"
date +%T
ansible-playbook -i inventory.ini pg_prometheus.yml
echo "pg_prometheus GOTOVO"
date +%T
ansible-playbook -i inventory.ini pg_grafana.yml
echo "pg_grafana GOTOVO"
date +%T