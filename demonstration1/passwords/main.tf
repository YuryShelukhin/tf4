terraform {
  required_version = "~> 1.13.4"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.165.0"
    }
  }
}



resource "random_password" "input_vms" {
  for_each=toset(local.vms)
  length = 16
}

