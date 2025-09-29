# Inventory file for Ansible
resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory.ini"
  content  = <<EOT
[webservers]
${join("\n", [for name, fip in openstack_networking_floatingip_v2.fip_web : "${name} ansible_host=${fip.address} ansible_user=${var.ansible_user} private_ip=${openstack_networking_port_v2.port_web[name].all_fixed_ips[0]} server_label=${name}"])}

[lb]
loadbalancer ansible_host=${openstack_networking_floatingip_v2.fip_lb.address} ansible_user=${var.ansible_user}

[all:vars]
ansible_ssh_private_key_file=${var.identity_file}
ansible_ssh_common_args='-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null'
http_port=${var.http_port}
lb_port=${var.lb_port}
EOT
  depends_on = [
    openstack_networking_floatingip_associate_v2.assoc_web,
    openstack_networking_floatingip_associate_v2.assoc_lb
  ]
}
