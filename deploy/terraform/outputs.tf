output "webservers_public_ip" {
  description = "Map of webserver name to public IP"
  value       = { for name, fip in openstack_networking_floatingip_v2.fip_web : name => fip.address }
}

output "loadbalancer_public_ip" {
  value = openstack_networking_floatingip_v2.fip_lb.address
}

# output "webservers_private_ip" {
#   description = "Map of webserver name to private IP"
#   value       = { for name, port in openstack_networking_port_v2.port_web : name => port.all_fixed_ips[0] }
# }

output "http_port" {
  value = var.http_port
}

output "lb_port" {
  value = var.lb_port
}
