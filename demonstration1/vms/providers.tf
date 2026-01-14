terraform {
  required_version = "~> 1.13.4"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.165.0"
    }
  }

  backend "s3" {
    bucket  = "tfstate-shelukhin"
    key     = "terraform.tfstate"
    region  = "ru-central1"
             
    # Встроенный механизм блокировок (Terraform >= 1.6)
    # Не требует отдельной базы данных!
    use_lockfile = true
         
    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }
         
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}

provider "yandex" {
  service_account_key_file = file("/home/yury/HW/terraform/04/secrets/authorized_key.json")
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone                     = "ru-central1-a" #(Optional) 
}

