# Домашнее задание к занятию «Продвинутые методы работы с Terraform». Шелухин Юрий.



### Задание 1

1. Возьмите из [демонстрации к лекции готовый код](https://github.com/netology-code/ter-homeworks/tree/main/04/demonstration1) для создания с помощью двух вызовов remote-модуля -> двух ВМ, относящихся к разным проектам(marketing и analytics) используйте labels для обозначения принадлежности.  В файле cloud-init.yml необходимо использовать переменную для ssh-ключа вместо хардкода. Передайте ssh-ключ в функцию template_file в блоке vars ={} .
Воспользуйтесь [**примером**](https://grantorchard.com/dynamic-cloudinit-content-with-terraform-file-templates/). Обратите внимание, что ssh-authorized-keys принимает в себя список, а не строку.
3. Добавьте в файл cloud-init.yml установку nginx.
4. Предоставьте скриншот подключения к консоли и вывод команды ```sudo nginx -t```, скриншот консоли ВМ yandex cloud с их метками. Откройте terraform console и предоставьте скриншот содержимого модуля. Пример: > module.marketing_vm
------
В случае использования MacOS вы получите ошибку "Incompatible provider version" . В этом случае скачайте remote модуль локально и поправьте в нем версию template провайдера на более старую.

**Решение**

1. Изучим готовый код. Исправим его под условия задания, дополним директорию vms секретами (terraform.tfvars), исправим providers.tf, variables.tf, main.tf, cloud-init.yml, remote_state_outpost.tf.    
3. Добавим в файл cloud-init.yml установку nginx и его запуск. 
4. Запустим проект. Проверим выполнение я консоли Яндекс, а  также наличие меток. 
   
<img src = "img/1-4-1.png" width = 60%> 
<img src = "img/1-4-2.png" width = 60%> 

Зайдем на одну из созданных ВМ и проверим работу nginx.    
`ssh -i /home/yury/HW/terraform/04/secrets/yandex-cloud-key ubuntu@89.169.187.177`

<img src = "img/1-4-3.png" width = 60%>

Откроем terraform console и проверим содержимое модуля. 

<img src = "img/1-4-4.png" width = 60%>

---


### Задание 2

1. Напишите локальный модуль vpc, который будет создавать 2 ресурса: **одну** сеть и **одну** подсеть в зоне, объявленной при вызове модуля, например: ```ru-central1-a```.
2. Вы должны передать в модуль переменные с названием сети, zone и v4_cidr_blocks.
3. Модуль должен возвращать в root module с помощью output информацию о yandex_vpc_subnet. Пришлите скриншот информации из terraform console о своем модуле. Пример: > module.vpc_dev  
4. Замените ресурсы yandex_vpc_network и yandex_vpc_subnet созданным модулем. Не забудьте передать необходимые параметры сети из модуля vpc в модуль с виртуальной машиной.
5. Сгенерируйте документацию к модулю с помощью terraform-docs.
 
Пример вызова

```
module "vpc_dev" {
  source       = "./vpc"
  env_name     = "develop"
  zone = "ru-central1-a"
  cidr = "10.0.1.0/24"
}
```
**Решение**

1. Создадим по примеру модули VPC на каждую зону (a и b) к обоим проектам, подготовленным в первом задании. В корневой директории создадим папку VPC, в которую поместим три terraform файла (main, outputs, variables). В корневом модуле укажем ресурсы модулей VPC.
2. Передадим в модуль переменные с названием сети, zone и v4_cidr_blocks.
3. Исправим outputs и проверим с поиощью консоли и Yandex-консоли.   
   
<img src = "img/2-3-1.png" width = 60%> 
<img src = "img/2-3-2.png" width = 60%> 
<img src = "img/2-3-3.png" width = 60%> 
<img src = "img/2-3-4.png" width = 60%> 

4.  В данном задании явные ресурсы yandex_vpc_network и yandex_vpc_subnet были изначально замены на модули, и одновременно не запускались ввиду конфликта.   Передачу необходимых параметров сети из модулей vpc в модули с виртуальной машиной видно в выводе консоли (рисунок выше), по присвоенным ID сетям и подсетям.  
5.  Создадим документацию корневого модуля и модуля VPC.
`sudo snap install terraform-docs`
`terraform-docs markdown table --output-file docs.md .`

<img src = "img/2-5-1.png" width = 60%> 
<img src = "img/2-5-2.png" width = 60%> 

---

### Задание 3
1. Выведите список ресурсов в стейте.
2. Полностью удалите из стейта модуль vpc.
3. Полностью удалите из стейта модуль vm.
4. Импортируйте всё обратно. Проверьте terraform plan. Значимых(!!) изменений быть не должно.
Приложите список выполненных команд и скриншоты процессы.

**Решение**

1. ` terraform state list`  
   
<img src = "img/3-1-1.png" width = 60%> 

2. `terraform state rm module.vpc_develop_a`  
   `terraform state rm module.vpc_develop_b`

<img src = "img/3-2.png" width = 60%> 

3. `terraform state rm module.marketing`  
   `terraform state rm module.analytics`

<img src = "img/3-3-0.png" width = 60%> 
<img src = "img/3-3.png" width = 60%> 

4. Импортируем обратно
`terraform import 'module.vpc_develop_a.yandex_vpc_network.network' enptqjthmthvnvjlvc23`  
`terraform import 'module.vpc_develop_b.yandex_vpc_network.network' enpngf6l1crhtkhit48b`  
`terraform import 'module.vpc_develop_b.yandex_vpc_subnet.subnet' e2lvkb2m7nhsrrhetkvs`  
`terraform import 'module.vpc_develop_a.yandex_vpc_subnet.subnet' e9b3qe0v4309b8hg23k9`  
`terraform import 'module.marketing.yandex_compute_instance.vm[0]' fhmhn1bf3u3d7f57r4l8`  
`terraform import 'module.marketing.yandex_compute_instance.vm[1]' epdmbh84sdrhl00qm7l2`  
`terraform import 'module.analytics.yandex_compute_instance.vm[0]' fhm1ajooriud556eu1jh`    


<img src = "img/3-4-1.png" width = 60%> 
<img src = "img/3-4-2.png" width = 60%> 
<img src = "img/3-4-3.png" width = 60%> 
<img src = "img/3-4-4.png" width = 60%> 
<img src = "img/3-4-5.png" width = 60%> 
<img src = "img/3-4-6.png" width = 60%> 
<img src = "img/3-4-7.png" width = 60%>  

После импорта почти нет изменений, но есть небольшая разница в атрибуте allow_stopping_for_update.    

<img src = "img/3-4-8.png" width = 60%> 

---


### Задание 4*

1. Измените модуль vpc так, чтобы он мог создать подсети во всех зонах доступности, переданных в переменной типа list(object) при вызове модуля.  
  
Пример вызова
```
module "vpc_prod" {
  source       = "./vpc"
  env_name     = "production"
  subnets = [
    { zone = "ru-central1-a", cidr = "10.0.1.0/24" },
    { zone = "ru-central1-b", cidr = "10.0.2.0/24" },
    { zone = "ru-central1-c", cidr = "10.0.3.0/24" },
  ]
}

module "vpc_dev" {
  source       = "./vpc"
  env_name     = "develop"
  subnets = [
    { zone = "ru-central1-a", cidr = "10.0.1.0/24" },
  ]
}
```

Предоставьте код, план выполнения, результат из консоли YC.

**Решение**

1. Для решения задвния  создадим дубликат - директорию с именем [**task4**](task4/), в которой изменим модуль VPC.  
2. Переработаем файлы [**main.tf**](task4/vpc/main.tf), [**outputs.tf**](task4/vpc/outputs.tf) и [**variables.tf**](task4/vpc/variables.tf), а также файл`[**main.tf**](task4/vms/main.tf) в корневой директории, в котором, в том числе, укажем актальные зоны Yandex-cloud.  
3. Запустим проект. 
   
<img src = "img/4-1.png" width = 60%> 

---


### Задание 5*

1. Напишите модуль для создания кластера managed БД Mysql в Yandex Cloud с одним или несколькими(2 по умолчанию) хостами в зависимости от переменной HA=true или HA=false. Используйте ресурс yandex_mdb_mysql_cluster: передайте имя кластера и id сети.
2. Напишите модуль для создания базы данных и пользователя в уже существующем кластере managed БД Mysql. Используйте ресурсы yandex_mdb_mysql_database и yandex_mdb_mysql_user: передайте имя базы данных, имя пользователя и id кластера при вызове модуля.
3. Используя оба модуля, создайте кластер example из одного хоста, а затем добавьте в него БД test и пользователя app. Затем измените переменную и превратите сингл хост в кластер из 2-х серверов.
4. Предоставьте план выполнения и по возможности результат. Сразу же удаляйте созданные ресурсы, так как кластер может стоить очень дорого. Используйте минимальную конфигурацию.

### Задание 6*
1. Используя готовый yandex cloud terraform module и пример его вызова(examples/simple-bucket): https://github.com/terraform-yc-modules/terraform-yc-s3 .
Создайте и не удаляйте для себя s3 бакет размером 1 ГБ(это бесплатно), он пригодится вам в ДЗ к 5 лекции.

### Задание 7*

1. Разверните у себя локально vault, используя docker-compose.yml в проекте.
2. Для входа в web-интерфейс и авторизации terraform в vault используйте токен "education".
3. Создайте новый секрет по пути http://127.0.0.1:8200/ui/vault/secrets/secret/create
Path: example  
secret data key: test 
secret data value: congrats!  
4. Считайте этот секрет с помощью terraform и выведите его в output по примеру:
```
provider "vault" {
 address = "http://<IP_ADDRESS>:<PORT_NUMBER>"
 skip_tls_verify = true
 token = "education"
}
data "vault_generic_secret" "vault_example"{
 path = "secret/example"
}

output "vault_example" {
 value = "${nonsensitive(data.vault_generic_secret.vault_example.data)}"
} 

Можно обратиться не к словарю, а конкретному ключу:
terraform console: >nonsensitive(data.vault_generic_secret.vault_example.data.<имя ключа в секрете>)
```
5. Попробуйте самостоятельно разобраться в документации и записать новый секрет в vault с помощью terraform. 

### Задание 8*
Попробуйте самостоятельно разобраться в документаци и с помощью terraform remote state разделить root модуль на два отдельных root-модуля: создание VPC , создание ВМ . 






