module "vpc_develop" {
  source   = "../vpc"
  env_name = "develop"
  subnets = [
    { zone = "ru-central1-a", cidr = "10.0.1.0/24" },
    { zone = "ru-central1-b", cidr = "10.0.2.0/24" },
    { zone = "ru-central1-d", cidr = "10.0.3.0/24" },
  ]
}

module "marketing" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main"
  env_name       = "develop" 
  network_id     = module.vpc_develop.network_id 
  subnet_zones   = module.vpc_develop.zones
  subnet_ids     = values(module.vpc_develop.subnet_ids)
  instance_name  = "webs"
  instance_count = 2
  image_family   = "ubuntu-2004-lts"
  public_ip      = true

  labels = { 
    owner= "ivanov"
    project = "marketing"
  }

  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yml", {
      ssh_public_key = file("/home/yury/HW/terraform/04/secrets/yandex-cloud-key.pub")
    })
    serial-port-enable = 1
  }

}

module "analytics" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main"
  env_name       = "stage"
  network_id     = module.vpc_develop.network_id
  subnet_zones   = [module.vpc_develop.zones[0]]
  subnet_ids     = [module.vpc_develop.subnet_ids[module.vpc_develop.zones[0]]]
  instance_name  = "web-stage"
  instance_count = 1
  image_family   = "ubuntu-2004-lts"
  public_ip      = true


  labels = { 
    owner= "petrov"
    project = "analytics"
  }
  
  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yml", {
      ssh_public_key = file("/home/yury/HW/terraform/04/secrets/yandex-cloud-key.pub")
    })
    serial-port-enable = 1
  }

}

# Output для проверки в корневом модуле vms/main.tf
output "vpc_info" {
  value = {
    network_id = module.vpc_develop.network_id
    subnet_ids = module.vpc_develop.subnet_ids
    zones      = module.vpc_develop.zones
    cidr_list  = module.vpc_develop.cidr_blocks
  }
  description = "Информация о созданной VPC"
}