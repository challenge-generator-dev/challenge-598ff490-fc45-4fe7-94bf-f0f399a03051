// Entradas del modulo de observabilidad: identifican la instancia vigilada y
// gobiernan la alarma de comprobacion de estado sin acoplar el modulo a la
// implementacion interna de computo.

variable "project_name" {
  description = "Proyecto al que pertenece la alarma. Se usa en el prefijo de nombres y en la etiqueta comun Project."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno observado por la alarma. Limita los valores admitidos para evitar alarmas huerfanas en entornos no soportados."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio cuya instancia se vigila. Se refleja en el nombre y en las etiquetas comunes de la alarma."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras, numeros o guiones."
  }
}

variable "instance_id" {
  description = "Identificador de la instancia EC2 recibida desde el modulo de computo. Es la dimension InstanceId de la alarma; no se acepta una IP ni un ARN en su lugar."
  type        = string
  nullable    = false
}

variable "alarm_evaluation_periods" {
  description = "Numero de periodos consecutivos que deben incumplir la metrica antes de disparar la alarma."
  type        = number
  default     = 2

  validation {
    condition     = var.alarm_evaluation_periods >= 1 && var.alarm_evaluation_periods <= 10 && floor(var.alarm_evaluation_periods) == var.alarm_evaluation_periods
    error_message = "alarm_evaluation_periods debe ser un entero entre 1 y 10: fuera de ese rango la alarma es demasiado sensible o demasiado lenta."
  }
}

variable "alarm_period_seconds" {
  description = "Duracion de cada periodo de evaluacion en segundos. CloudWatch exige granularidad de 60 segundos para las metricas estandar de EC2."
  type        = number
  default     = 300

  validation {
    condition     = var.alarm_period_seconds >= 60 && var.alarm_period_seconds % 60 == 0
    error_message = "alarm_period_seconds debe ser de 60 segundos o un multiplo de 60 mayor o igual que 60."
  }
}

variable "alarm_status_check_failed_threshold" {
  description = "Umbral de la metrica StatusCheckFailed. La metrica solo publica 0 o 1, por lo que cualquier valor distinto de 1 deja la alarma inutilizable."
  type        = number
  default     = 1

  validation {
    condition     = var.alarm_status_check_failed_threshold == 1
    error_message = "alarm_status_check_failed_threshold debe ser exactamente 1: StatusCheckFailed es binaria y un umbral distinto nunca se dispara o se dispara siempre."
  }
}

variable "alarm_treat_missing_data" {
  description = "Tratamiento de los periodos sin datos. missing conserva el comportamiento nativo de CloudWatch; breaching fuerza el disparo ante ausencia de muestras."
  type        = string
  default     = "missing"
  nullable    = false

  validation {
    condition     = contains(["missing", "notBreaching", "breaching", "ignore"], var.alarm_treat_missing_data)
    error_message = "alarm_treat_missing_data debe ser uno de: missing, notBreaching, breaching o ignore."
  }
}

variable "alarm_actions" {
  description = "Acciones ejecutadas cuando la alarma entra en estado ALARM. Si se suministran, cada elemento debe ser un ARN valido de SNS, Lambda, Systems Manager o Auto Scaling."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for action_arn in var.alarm_actions :
      can(regex("^arn:aws[a-zA-Z-]*:[a-z0-9-]+:[a-z0-9-]*:[0-9]{12}:.+$", action_arn))
    ])
    error_message = "Cada elemento de alarm_actions debe ser un ARN de AWS bien formado, por ejemplo arn:aws:sns:us-east-1:123456789012:notificaciones."
  }
}

variable "ok_actions" {
  description = "Acciones ejecutadas cuando la alarma vuelve a estado OK, usadas para la recuperacion automatica o el cierre de incidentes."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for action_arn in var.ok_actions :
      can(regex("^arn:aws[a-zA-Z-]*:[a-z0-9-]+:[a-z0-9-]*:[0-9]{12}:.+$", action_arn))
    ])
    error_message = "Cada elemento de ok_actions debe ser un ARN de AWS bien formado y pertenecer a la misma cuenta y particion del despliegue."
  }
}

variable "insufficient_data_actions" {
  description = "Acciones ejecutadas cuando la alarma queda en INSUFFICIENT_DATA. Se valida su formato aunque la lista sea opcional."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for action_arn in var.insufficient_data_actions :
      can(regex("^arn:aws[a-zA-Z-]*:[a-z0-9-]+:[a-z0-9-]*:[0-9]{12}:.+$", action_arn))
    ])
    error_message = "Cada elemento de insufficient_data_actions debe ser un ARN de AWS valido; no se aceptan nombres sueltos ni ARN incompletos."
  }
}

variable "alarm_cpu_threshold" {
  description = "Referencia porcentual de CPU para los tableros o alarmas complementarias del servicio. No altera la alarma binaria de comprobacion de estado."
  type        = number
  default     = 80

  validation {
    condition     = var.alarm_cpu_threshold > 0 && var.alarm_cpu_threshold <= 100
    error_message = "alarm_cpu_threshold debe ser un porcentaje mayor que 0 y menor o igual que 100."
  }
}

variable "enable_detailed_monitoring" {
  description = "Indica si el computo publica metricas con granularidad de un minuto. Se conserva como entrada para mantener coherencia con el modulo de computo."
  type        = bool
  default     = true
}

variable "additional_tags" {
  description = "Etiquetas complementarias de costo o propiedad. Las etiquetas obligatorias se fusionan despues para que no puedan ser reemplazadas."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = length(setintersection(keys(var.additional_tags), ["Project", "Environment", "Service", "ManagedBy"])) == 0
    error_message = "additional_tags no puede redefinir las etiquetas obligatorias Project, Environment, Service o ManagedBy."
  }
}