output "webservers_public_ip" {
  description = "Map of webserver name to public IP"
  value       = { for name, fip in openstack_networking_floatingip_v2.fip_web : name => fip.address }
}

output "loadbalancer_public_ip" {
  value = openstack_networking_floatingip_v2.fip_lb.address
}
