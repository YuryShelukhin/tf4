variable "env_name" {
  description = "Environment name"
  type        = string
}

variable "subnets" {
  description = "List of subnets with zone and CIDR"
  type = list(object({
    zone = string
    cidr = string
  }))
  default = []
}