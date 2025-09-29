variable "network_name" {
  description = "Neutron network name"
  type        = string
  default     = "a1_network"
}

variable "subnet_cidr" {
  description = "CIDR for the private subnet"
  type        = string
  default     = "192.168.0.0/24"
}

variable "router_name" {
  description = "Router name"
  type        = string
  default     = "a1_router"
}

variable "external_network_id" {
  description = "External network ID for router gateway"
  type        = string
  default     = "31594641-fec9-4b8c-bb86-32553208d1f3"
}

variable "security_group_name" {
  description = "Name of the security group"
  type        = string
  default     = "a1_secgroup"
}

variable "web_secgroup_name" {
  description = "Security group name for webservers"
  type        = string
  default     = "a1_web_secgroup"
}

variable "lb_secgroup_name" {
  description = "Security group name for load balancer"
  type        = string
  default     = "a1_lb_secgroup"
}

variable "image_name" {
  description = "Image to use for instances"
  type        = string
  default     = "Ubuntu server 24.04.3 autoupgrade"
}

variable "flavor_id" {
  description = "Flavor ID for instances"
  type        = string
  default     = "c1-r1-d10"
}

variable "key_name" {
  description = "OpenStack keypair name"
  type        = string
  default     = "sv222rr-keypair"
}

variable "identity_file" {
  description = "OpenStack identity file"
  type        = string
  default     = "~/.ssh/sv222rr-keypair.pem"
}

variable "ansible_user" {
  description = "Ansible user"
  type        = string
  default     = "ubuntu"
}

variable "floating_ip_pool" {
  description = "External floating IP pool name"
  type        = string
  default     = "campus"
}

variable "web_instance_set" {
  description = "Set of webserver names to create"
  type        = set(string)
  default     = ["webserver1", "webserver2"]
}

variable "ssh_port" {
  description = "SSH port"
  type        = number
  default     = 22
}

variable "http_port" {
  description = "HTTP port"
  type        = number
  default     = 80
}

variable "https_port" {
  description = "HTTPS port"
  type        = number
  default     = 443
}

variable "lb_port" {
  description = "LB port"
  type        = number
  default     = 8082
}
