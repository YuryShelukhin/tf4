terraform {
  required_version = "~> 1.13.4"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.165.0"
    }
  }
}


# Создаем сеть
resource "yandex_vpc_network" "network" {
  name = var.env_name
}

# Создаем подсеть
resource "yandex_vpc_subnet" "subnet" {
  name           = "${var.env_name}-${var.zone}"
  zone           = var.zone
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = [var.cidr]
}