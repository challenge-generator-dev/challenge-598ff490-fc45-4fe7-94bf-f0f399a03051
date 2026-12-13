# Entradas del módulo de cómputo. Las validaciones detienen el aprovisionamiento
# antes de crear recursos cuando una AMI, un tipo de instancia o un volumen no
# cumple el contrato de seguridad y capacidad definido para el servicio.

variable "project_name" {
  description = "Proyecto propietario de la instancia. Forma parte del prefijo de nombres y de las etiquetas obligatorias."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minúscula, contener solo letras, números o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno en el que se despliega el cómputo."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio ejecutado por la instancia y utilizado en nombres y etiquetas."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minúscula y contener únicamente letras minúsculas, números o guiones."
  }
}

variable "ami_id" {
  description = "AMI del sistema operativo. Se admiten identificadores AWS con 8 o 17 caracteres hexadecimales después del prefijo ami-."
  type        = string
  default     = "ami-0c02fb55956c7d316"
  nullable    = false

  validation {
    condition     = can(regex("^ami-[0-9a-f]{8}([0-9a-f]{9})?$", var.ami_id))
    error_message = "ami_id debe tener el formato ami- seguido de exactamente 8 o 17 caracteres hexadecimales en minúscula."
  }
}

variable "instance_type" {
  description = "Tipo de instancia solicitado para el servicio de notificaciones."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe usar el formato familia.tamaño de AWS, por ejemplo t3.micro o m6i.large."
  }
}

variable "allowed_instance_types" {
  description = "Lista permitida que limita el cómputo a familias y tamaños aprobados para el entorno."
  type        = list(string)
  default     = ["t3.micro", "t3.small", "t3.medium"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_instance_types) > 0 &&
      length(var.allowed_instance_types) == length(distinct(var.allowed_instance_types)) &&
      alltrue([
        for instance_type in var.allowed_instance_types :
        can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", instance_type))
      ])
    )
    error_message = "allowed_instance_types debe ser una lista no vacía, sin duplicados y con tipos de instancia AWS válidos."
  }
}

variable "subnet_id" {
  description = "Subred privada en la que se ubicará la instancia. Debe pertenecer a una de las zonas de la red del servicio."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^subnet-[0-9a-f]{8}([0-9a-f]{9})?$", var.subnet_id))
    error_message = "subnet_id debe ser un identificador de subred AWS válido."
  }
}

variable "security_group_ids" {
  description = "Grupos de seguridad que aplican las reglas de entrada y salida de mínimo privilegio a la instancia."
  type        = list(string)
  nullable    = false

  validation {
    condition = (
      length(var.security_group_ids) > 0 &&
      length(var.security_group_ids) == length(distinct(var.security_group_ids)) &&
      alltrue([
        for security_group_id in var.security_group_ids :
        can(regex("^sg-[0-9a-f]{8}([0-9a-f]{9})?$", security_group_id))
      ])
    )
    error_message = "security_group_ids debe contener al menos un identificador sg- válido y no puede tener duplicados."
  }
}

variable "root_volume_size_gb" {
  description = "Capacidad del volumen raíz en GiB. El rango evita discos insuficientes para el sistema y crecimientos accidentales."
  type        = number
  default     = 20
  nullable    = false

  validation {
    condition = (
      var.root_volume_size_gb >= 8 &&
      var.root_volume_size_gb <= 1024 &&
      floor(var.root_volume_size_gb) == var.root_volume_size_gb
    )
    error_message = "root_volume_size_gb debe ser un entero entre 8 y 1024 GiB."
  }
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS para el disco raíz. Se limita a opciones de propósito general disponibles para el servicio."
  type        = string
  default     = "gp3"
  nullable    = false

  validation {
    condition     = contains(["gp2", "gp3"], var.root_volume_type)
    error_message = "root_volume_type debe ser gp2 o gp3."
  }
}

variable "enable_detailed_monitoring" {
  description = "Habilita el monitoreo detallado de CloudWatch para observar el comportamiento de la instancia con mayor resolución."
  type        = bool
  default     = true
  nullable    = false
}

variable "additional_tags" {
  description = "Etiquetas adicionales de costo o propiedad. No pueden reemplazar las etiquetas obligatorias del módulo."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = (
      length(setintersection(
        keys(var.additional_tags),
        ["Project", "Environment", "Service", "ManagedBy", "Name", "Component"]
      )) == 0 &&
      alltrue([
        for key, value in var.additional_tags :
        length(trimspace(key)) > 0 && length(trimspace(key)) <= 128 &&
        length(value) <= 256
      ])
    )
    error_message = "additional_tags no puede redefinir etiquetas reservadas y debe respetar las longitudes máximas de AWS."
  }
}