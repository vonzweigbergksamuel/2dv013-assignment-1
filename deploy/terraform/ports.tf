# Ports
resource "openstack_networking_port_v2" "port_web" {
  for_each           = var.web_instance_set
  name               = "port_${each.key}"
  network_id         = openstack_networking_network_v2.a1_network.id
  admin_state_up     = "true"
  security_group_ids = [openstack_networking_secgroup_v2.web_secgroup.id]
  depends_on         = [openstack_networking_subnet_v2.a1_subnet]
}

resource "openstack_networking_port_v2" "port_lb" {
  name               = "port_loadbalancer"
  network_id         = openstack_networking_network_v2.a1_network.id
  admin_state_up     = "true"
  security_group_ids = [openstack_networking_secgroup_v2.lb_secgroup.id]
  depends_on         = [openstack_networking_subnet_v2.a1_subnet]
}
