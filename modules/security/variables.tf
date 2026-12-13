variable "project_name" {
  description = "Proyecto propietario del grupo de seguridad. Se utiliza en las etiquetas comunes y en el prefijo de nombres."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno al que pertenece el grupo de seguridad."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio protegido por el grupo de seguridad. Se incorpora a las etiquetas y al nombre del recurso."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras minusculas, numeros o guiones."
  }
}

variable "vpc_id" {
  description = "Identificador de la VPC donde se crea el grupo de seguridad. Todas sus reglas quedan limitadas a ese dominio de red."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "vpc_id debe ser un identificador AWS valido con formato vpc- seguido de 8 o 17 caracteres hexadecimales."
  }
}

variable "service_port" {
  description = "Puerto TCP en el que escucha el servicio de notificaciones. Es el unico puerto expuesto a los origenes de ingreso autorizados."
  type        = number
  nullable    = false

  validation {
    condition = (
      floor(var.service_port) == var.service_port &&
      var.service_port >= 1 &&
      var.service_port <= 65535
    )
    error_message = "service_port debe ser un numero entero comprendido entre 1 y 65535."
  }
}

variable "allowed_ingress_cidrs" {
  description = "Bloques CIDR IPv4 desde los que se permite alcanzar el puerto del servicio. Deben ser origenes explicitos y nunca una apertura al mundo."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.allowed_ingress_cidrs) > 0
    error_message = "allowed_ingress_cidrs debe contener al menos un origen autorizado; un servicio sin consumidores declarados no debe aprovisionarse."
  }

  validation {
    condition = alltrue([
      for cidr in var.allowed_ingress_cidrs :
      can(cidrnetmask(cidr))
    ])
    error_message = "Cada elemento de allowed_ingress_cidrs debe ser un bloque CIDR IPv4 valido, por ejemplo 10.20.0.0/16."
  }

  validation {
    condition = alltrue([
      for cidr in var.allowed_ingress_cidrs :
      !contains(["0.0.0.0/0", "::/0"], cidr)
    ])
    error_message = "El servicio no puede exponerse a Internet: 0.0.0.0/0 y ::/0 no son origenes de ingreso permitidos."
  }

  validation {
    condition     = length(var.allowed_ingress_cidrs) == length(distinct(var.allowed_ingress_cidrs))
    error_message = "allowed_ingress_cidrs no debe contener bloques repetidos; cada origen se declara una sola vez."
  }
}

variable "egress_rules" {
  description = "Reglas de salida tipadas. Cada regla declara protocolo, rango de puertos, destinos CIDR y una justificacion operativa."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  nullable = false

  default = [
    {
      description = "Salida HTTPS para APIs externas y servicios de notificacion"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  validation {
    condition     = length(var.egress_rules) > 0
    error_message = "egress_rules debe declarar al menos una salida necesaria para la operacion del servicio."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      length(trimspace(rule.description)) >= 10
    ])
    error_message = "Cada regla de salida debe incluir una descripcion de al menos 10 caracteres que justifique su apertura."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      floor(rule.from_port) == rule.from_port &&
      floor(rule.to_port) == rule.to_port &&
      rule.from_port >= 1 &&
      rule.from_port <= 65535 &&
      rule.to_port >= rule.from_port &&
      rule.to_port <= 65535
    ])
    error_message = "Los puertos de salida deben ser enteros entre 1 y 65535, y to_port debe ser mayor o igual que from_port."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      contains(["tcp", "udp"], lower(rule.protocol))
    ])
    error_message = "El protocolo de cada regla de salida debe ser tcp o udp; no se permite all ni protocolos sin control de puertos."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      length(rule.cidr_blocks) > 0 &&
      length(rule.cidr_blocks) == length(distinct(rule.cidr_blocks)) &&
      alltrue([
        for cidr in rule.cidr_blocks :
        can(cidrnetmask(cidr))
      ])
    ])
    error_message = "Cada regla de salida necesita destinos CIDR IPv4 validos y no repetidos."
  }
}

variable "additional_tags" {
  description = "Etiquetas complementarias de costo o propiedad. Las etiquetas obligatorias se aplican despues y no pueden ser reemplazadas."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = length(setintersection(
      keys(var.additional_tags),
      ["Project", "Environment", "Service", "ManagedBy"]
    )) == 0
    error_message = "additional_tags no puede redefinir las etiquetas obligatorias Project, Environment, Service o ManagedBy."
  }
}