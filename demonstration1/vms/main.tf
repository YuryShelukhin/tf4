module "vpc_develop_a" {
  source   = "../vpc"
  env_name = "analitics"
  zone     = "ru-central1-a"
  cidr     = "10.0.1.0/24"
}

module "vpc_develop_b" {
  source   = "../vpc"
  env_name = "marketing"
  zone     = "ru-central1-b"
  cidr     = "10.0.2.0/24"
}

# checkov:skip=CKV_TF_1: Используем фиксированный тег версии 1.0.0 вместо хэша коммит
module "marketing" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=1.0.0"
  env_name       = "develop" 
  network_id     = module.vpc_develop_a.network_id  
  subnet_zones   = ["ru-central1-a", "ru-central1-b"]
  subnet_ids     = [module.vpc_develop_a.subnet_id, module.vpc_develop_b.subnet_id]
  instance_name  = "webs"
  instance_count = 2
  image_family   = "ubuntu-2004-lts"
  public_ip      = true

  labels = { 
    owner= "ivanov",
    project = "marketing"
  }

  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yml", {
      ssh_public_key = file("/home/yury/HW/terraform/04/secrets/yandex-cloud-key.pub")
    })
    serial-port-enable = 1
  }

}

# checkov:skip=CKV_TF_1: Используем фиксированный тег версии 1.0.0 вместо хэша коммит
module "analytics" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=1.0.0"
  env_name       = "stage"
  network_id     = module.vpc_develop_a.network_id
  subnet_zones   = ["ru-central1-a"]
  subnet_ids     = [module.vpc_develop_a.subnet_id]
  instance_name  = "web-stage"
  instance_count = 1
  image_family   = "ubuntu-2004-lts"
  public_ip      = true


  labels = { 
    owner= "petrov",
    project = "analytics"
  }
  
  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yml", {
      ssh_public_key = file("/home/yury/HW/terraform/04/secrets/yandex-cloud-key.pub")
    })
    serial-port-enable = 1
  }

}

/*
#Пример передачи cloud-config в ВМ для демонстрации №3
data "template_file" "cloudinit" {
  template = file("${path.module}/cloud-init.yml")
  
  vars = {
    ssh_public_key = file("/home/yury/HW/terraform/04/secrets/yandex-cloud-key.pub")  
  }
}
*/

# ../vpc/outputs.tf - ДОЛЖЕН ВЫГЛЯДЕТЬ ТАК:

# Output для проверки в корневом модуле vms/main.tf
output "vpc_a_info" {
  value = {
    network_id = module.vpc_develop_a.network_id
    subnet_id  = module.vpc_develop_a.subnet_id
    zone       = module.vpc_develop_a.zone
    cidr       = module.vpc_develop_a.cidr
  }
  description = "Информация о VPC в зоне A"
}

output "vpc_b_info" {
  value = {
    network_id = module.vpc_develop_b.network_id
    subnet_id  = module.vpc_develop_b.subnet_id
    zone       = module.vpc_develop_b.zone
    cidr       = module.vpc_develop_b.cidr
  }
  description = "Информация о VPC в зоне B"
}

output "vm_instances" {
  value = {
    marketing = module.marketing[*]
    analytics = module.analytics[*]
  }
  description = "Созданные виртуальные машины"
}