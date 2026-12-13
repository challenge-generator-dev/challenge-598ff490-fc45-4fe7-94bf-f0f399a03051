variable "vpc_id" {
  description = "Identificador de la VPC donde se crean las subredes del servicio. Debe corresponder a una VPC ya aprovisionada por el modulo de red."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0
    error_message = "vpc_id debe identificar una VPC existente y no puede estar vacio."
  }
}

variable "subnet_cidrs" {
  description = "Bloques CIDR IPv4 de las subredes. El orden se corresponde con availability_zones: cada posicion representa un par CIDR-zona."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.subnet_cidrs) > 0
    error_message = "subnet_cidrs debe contener al menos un bloque CIDR para poder crear una subred."
  }

  validation {
    condition = alltrue([
      for cidr in var.subnet_cidrs :
      can(regex("^([0-9]{1,3}[.]){3}[0-9]{1,3}/(1[6-9]|2[0-8])$", cidr)) &&
      can(cidrhost(cidr, 0))
    ])
    error_message = "Cada elemento de subnet_cidrs debe ser un CIDR IPv4 valido con prefijo entre /16 y /28, apto para una subred de VPC."
  }
}

variable "availability_zones" {
  description = "Zonas utilizables para las subredes. Cada objeto conserva el id estable de la zona y su nombre visible para mantener correspondencia CIDR-zona."
  type = list(object({
    id   = string
    name = string
  }))
  nullable = false

  validation {
    condition     = length(var.availability_zones) > 0
    error_message = "availability_zones debe contener al menos una zona utilizable descubierta para la cuenta."
  }

  validation {
    condition = alltrue([
      for zone in var.availability_zones :
      try(
        length(trimspace(zone.id)) > 0 &&
        length(trimspace(zone.name)) > 0,
        false
      )
    ])
    error_message = "Cada zona debe ser un objeto completo con los atributos id y name informados; no se admiten valores nulos ni cadenas vacias."
  }

  validation {
    condition = (
      length(distinct([for zone in var.availability_zones : zone.id])) == length(var.availability_zones) &&
      length(distinct([for zone in var.availability_zones : zone.name])) == length(var.availability_zones)
    )
    error_message = "availability_zones no puede repetir identificadores ni nombres de zona: cada subred necesita una clave estable y unica."
  }
}

variable "project_name" {
  description = "Proyecto propietario de las subredes. Forma parte de las etiquetas comunes y del prefijo de nombres."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno al que pertenecen las subredes y que se publica en sus etiquetas."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio de negocio asociado a las subredes. Se utiliza en las etiquetas comunes y en la nomenclatura."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras, numeros o guiones."
  }
}

variable "additional_tags" {
  description = "Etiquetas adicionales de costo o propiedad. Las etiquetas obligatorias de gobierno se aplican despues y no pueden ser reemplazadas."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = length(setintersection(keys(var.additional_tags), ["Project", "Environment", "Service", "ManagedBy"])) == 0
    error_message = "additional_tags no puede redefinir las etiquetas obligatorias Project, Environment, Service o ManagedBy."
  }
}