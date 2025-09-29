# Floating IPs and associations
resource "openstack_networking_floatingip_v2" "fip_web" {
  for_each = var.web_instance_set
  pool     = var.floating_ip_pool
}

resource "openstack_networking_floatingip_v2" "fip_lb" {
  pool = var.floating_ip_pool
}

resource "openstack_networking_floatingip_associate_v2" "assoc_web" {
  for_each    = var.web_instance_set
  floating_ip = openstack_networking_floatingip_v2.fip_web[each.key].address
  port_id     = openstack_networking_port_v2.port_web[each.key].id
}

resource "openstack_networking_floatingip_associate_v2" "assoc_lb" {
  floating_ip = openstack_networking_floatingip_v2.fip_lb.address
  port_id     = openstack_networking_port_v2.port_lb.id
}
