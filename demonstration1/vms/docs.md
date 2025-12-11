<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.13.4 |
| <a name="requirement_yandex"></a> [yandex](#requirement\_yandex) | 0.165.0 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_analytics"></a> [analytics](#module\_analytics) | git::https://github.com/udjin10/yandex_compute_instance.git | main |
| <a name="module_marketing"></a> [marketing](#module\_marketing) | git::https://github.com/udjin10/yandex_compute_instance.git | main |
| <a name="module_vpc_develop_a"></a> [vpc\_develop\_a](#module\_vpc\_develop\_a) | ../vpc | n/a |
| <a name="module_vpc_develop_b"></a> [vpc\_develop\_b](#module\_vpc\_develop\_b) | ../vpc | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cloud_id"></a> [cloud\_id](#input\_cloud\_id) | ##cloud vars | `string` | n/a | yes |
| <a name="input_folder_id"></a> [folder\_id](#input\_folder\_id) | n/a | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_out"></a> [out](#output\_out) | n/a |
| <a name="output_vm_instances"></a> [vm\_instances](#output\_vm\_instances) | Созданные виртуальные машины |
| <a name="output_vpc_a_info"></a> [vpc\_a\_info](#output\_vpc\_a\_info) | Информация о VPC в зоне A |
| <a name="output_vpc_b_info"></a> [vpc\_b\_info](#output\_vpc\_b\_info) | Информация о VPC в зоне B |
<!-- END_TF_DOCS -->