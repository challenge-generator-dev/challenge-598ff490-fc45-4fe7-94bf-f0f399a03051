terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "project_name" {
  description = "Nombre corto del proyecto. Forma el prefijo de todos los recursos junto con el entorno y el servicio."
  type        = string
  default     = "pragma-notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno de despliegue. Solo se permiten valores controlados para evitar estados y nombres de recursos inconsistentes."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Nombre logico del servicio de notificaciones que se aprovisiona."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras, numeros o guiones."
  }
}

variable "aws_region" {
  description = "Region de AWS donde se descubren las zonas y se aprovisiona la infraestructura."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+$", var.aws_region))
    error_message = "aws_region debe tener un formato valido, por ejemplo us-east-1 o eu-west-2."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 principal de la VPC. Se restringe a prefijos que dejan capacidad para subredes por zona."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un bloque CIDR valido que Terraform pueda interpretar con cidrhost."
  }

  validation {
    condition     = can(regex("^([0-9]{1,3}[.]){3}[0-9]{1,3}/(1[6-9]|2[0-4])$", var.vpc_cidr))
    error_message = "vpc_cidr debe ser IPv4 y usar un prefijo seguro entre /16 y /24."
  }
}

variable "min_availability_zones" {
  description = "Cantidad minima de zonas de disponibilidad que debe descubrir el modulo de discovery para habilitar alta disponibilidad."
  type        = number
  default     = 2

  validation {
    condition     = var.min_availability_zones >= 2 && var.min_availability_zones <= 6 && floor(var.min_availability_zones) == var.min_availability_zones
    error_message = "min_availability_zones debe ser un entero entre 2 y 6; la arquitectura exige al menos dos zonas."
  }
}

variable "private_subnet_cidrs" {
  description = "Bloques CIDR privados, uno por zona de disponibilidad. El modulo de subredes los indexa por identificador de zona, nunca por posicion."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  nullable    = false

  validation {
    condition = (
      length(var.private_subnet_cidrs) >= 2 &&
      length(var.private_subnet_cidrs) == length(distinct(var.private_subnet_cidrs)) &&
      alltrue([
        for cidr in var.private_subnet_cidrs :
        can(cidrhost(cidr, 0)) && can(regex("^([0-9]{1,3}[.]){3}[0-9]{1,3}/(1[6-9]|2[0-8])$", cidr))
      ])
    )
    error_message = "private_subnet_cidrs debe contener al menos dos CIDR IPv4 unicos y validos, con prefijos entre /16 y /28."
  }
}

variable "enable_dns_support" {
  description = "Habilita la resolucion DNS dentro de la VPC."
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Habilita nombres DNS para los recursos de la VPC. No implica asignacion de IP publica."
  type        = bool
  default     = true
}

variable "service_port" {
  description = "Puerto TCP en el que el servicio de notificaciones recibe trafico interno."
  type        = number
  default     = 8080

  validation {
    condition     = var.service_port >= 1 && var.service_port <= 65535 && floor(var.service_port) == var.service_port
    error_message = "service_port debe ser un entero entre 1 y 65535."
  }
}

variable "allowed_ingress_cidrs" {
  description = "Origenes privados autorizados para invocar el servicio. Se prohiben explicitamente los rangos abiertos de Internet."
  type        = list(string)
  default     = ["10.0.0.0/8"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_ingress_cidrs) >= 1 &&
      alltrue([
        for cidr in var.allowed_ingress_cidrs :
        can(cidrhost(cidr, 0)) && cidr != "0.0.0.0/0" && cidr != "::/0"
      ])
    )
    error_message = "allowed_ingress_cidrs debe contener CIDR validos y no puede incluir 0.0.0.0/0 ni ::/0."
  }
}

variable "health_check_path" {
  description = "Ruta HTTP que expone el estado de salud del servicio de notificaciones."
  type        = string
  default     = "/health"
  nullable    = false

  validation {
    condition     = can(regex("^/[A-Za-z0-9/_-]*$", var.health_check_path))
    error_message = "health_check_path debe iniciar con / y contener unicamente caracteres validos de ruta."
  }
}

variable "instance_type" {
  description = "Tipo de instancia para el computo del servicio. Debe pertenecer a la lista permitida del entorno."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*[.][a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener un formato valido, por ejemplo t3.micro o m5.large."
  }
}

variable "allowed_instance_types" {
  description = "Lista permitida de tipos de instancia por entorno. Limita el costo y evita familias no aprobadas."
  type        = list(string)
  default     = ["t3.micro", "t3.small", "t3.medium"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_instance_types