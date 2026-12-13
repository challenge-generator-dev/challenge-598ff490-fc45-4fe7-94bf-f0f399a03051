variable "project_name" {
  description = "Proyecto al que pertenece la red. Se utiliza en la etiqueta comun Project y en el prefijo de nombres."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno desplegado dentro de la VPC."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio que consume la red, incluido en las etiquetas y en el nombre de la VPC."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras, numeros o guiones."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 principal de la VPC. Las subredes del servicio se derivan dentro de este rango."
  type        = string
  nullable    = false

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un CIDR valido: cidrhost no puede calcular una direccion dentro del bloque."
  }

  validation {
    condition     = can(regex("^([0-9]{1,3}[.]){3}[0-9]{1,3}/(1[6-9]|2[0-4])$", var.vpc_cidr))
    error_message = "vpc_cidr debe ser IPv4 con un prefijo seguro entre /16 y /24 para permitir subredes por zona."
  }
}

variable "enable_dns_support" {
  description = "Controla el soporte de resolucion DNS de la VPC."
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Controla la asignacion de nombres DNS internos. No habilita exposicion publica de la instancia."
  type        = bool
  default     = true
}

variable "additional_tags" {
  description = "Etiquetas complementarias de costo o propiedad. Las etiquetas comunes se aplican despues para que no puedan ser reemplazadas."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = length(setintersection(keys(var.additional_tags), ["Project", "Environment", "Service", "ManagedBy"])) == 0
    error_message = "additional_tags no puede redefinir las etiquetas obligatorias Project, Environment, Service o ManagedBy."
  }
}