# Instances
resource "openstack_compute_instance_v2" "webserver" {
  for_each   = var.web_instance_set
  name       = each.key
  image_name = var.image_name
  flavor_id  = var.flavor_id
  key_pair   = var.key_pair
  network {
    port = openstack_networking_port_v2.port_web[each.key].id
  }
}

resource "openstack_compute_instance_v2" "loadbalancer" {
  name       = "loadbalancer"
  image_name = var.image_name
  flavor_id  = var.flavor_id
  key_pair   = var.key_pair
  network {
    port = openstack_networking_port_v2.port_lb.id
  }
}
