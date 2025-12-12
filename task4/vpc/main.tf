terraform {
  required_version = "~> 1.13.4"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.165.0"
    }
  }
}

resource "yandex_vpc_network" "network" {
  name = var.env_name
}

resource "yandex_vpc_subnet" "subnets" {  
  for_each = { for idx, subnet in var.subnets : idx => subnet }

  name           = "${var.env_name}-${each.value.zone}"  
  zone           = each.value.zone                       
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = [each.value.cidr]                    
}