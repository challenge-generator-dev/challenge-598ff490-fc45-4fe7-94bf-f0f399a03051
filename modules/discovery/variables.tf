variable "expected_region" {
  description = "Region en la que se espera descubrir las zonas de disponibilidad. Permite contrastar el descubrimiento con la configuracion del entorno."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+$", var.expected_region))
    error_message = "expected_region debe tener un formato de region AWS valido, por ejemplo us-east-1 o eu-west-2."
  }
}

variable "min_availability_zones" {
  description = "Cantidad minima de zonas utilizables que el descubrimiento debe encontrar antes de componer la red multizona."
  type        = number
  default     = 2

  validation {
    condition     = var.min_availability_zones >= 2 && floor(var.min_availability_zones) == var.min_availability_zones
    error_message = "min_availability_zones debe ser un entero mayor o igual que 2: una sola zona no satisface la arquitectura."
  }
}

variable "exclude_zone_names" {
  description = "Zonas que se excluyen del descubrimiento, por ejemplo cuando no soportan el tipo de computo requerido."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = (
      length(var.exclude_zone_names) == length(distinct(var.exclude_zone_names)) &&
      alltrue([
        for zone_name in var.exclude_zone_names :
        can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+[a-z]$", zone_name))
      ])
    )
    error_message = "exclude_zone_names debe contener nombres de zona unicos y validos, por ejemplo us-east-1a."
  }
}