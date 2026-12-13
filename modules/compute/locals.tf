# Las etiquetas se centralizan para que instancia y volúmenes compartan la misma
# trazabilidad. additional_tags se combina primero: las claves obligatorias
# siempre prevalecen y no pueden ser sustituidas por valores del entorno.

locals {
  name_prefix = "${var.project_name}-${var.environment}-${var.service_name}"

  common_tags = merge(
    var.additional_tags,
    {
      Project     = var.project_name
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
      Component   = "compute"
    }
  )

  instance_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-instance"
      Role = "notification-service"
    }
  )

  root_volume_tags = merge(
    local.common_tags,
    {
      Name       = "${local.name_prefix}-root-volume"
      VolumeRole = "root"
      Encrypted  = "true"
    }
  )

  # Alias estable para los recursos que etiquetan todos los volúmenes EBS con
  # el mismo contrato. Mantiene separada la intención del nombre del volumen.
  volume_tags = local.root_volume_tags
}