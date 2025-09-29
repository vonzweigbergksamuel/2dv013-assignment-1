resource "openstack_networking_network_v2" "a1_network" {
  name           = var.network_name
  admin_state_up = "true"
}

resource "openstack_networking_subnet_v2" "a1_subnet" {
  network_id = openstack_networking_network_v2.a1_network.id
  cidr       = var.subnet_cidr
  ip_version = 4
}

resource "openstack_networking_router_v2" "a1_router" {
  name                = var.router_name
  admin_state_up      = true
  external_network_id = var.external_network_id
}

resource "openstack_networking_router_interface_v2" "a1_router_interface" {
  router_id = openstack_networking_router_v2.a1_router.id
  subnet_id = openstack_networking_subnet_v2.a1_subnet.id
}
