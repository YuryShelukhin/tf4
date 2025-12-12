output "network_id" {
  description = "ID of the VPC network"
  value       = yandex_vpc_network.network.id
}

output "subnet_ids" {
  description = "Map of subnet IDs by zone"
  value = {
    for idx, subnet in var.subnets :
    subnet.zone => yandex_vpc_subnet.subnets[idx].id
  }
}

output "zones" {
  description = "List of zones used for subnets"
  value = [for subnet in var.subnets : subnet.zone]
}

output "cidr_blocks" {
  description = "List of CIDR blocks used for subnets"
  value = [for subnet in var.subnets : subnet.cidr]
}