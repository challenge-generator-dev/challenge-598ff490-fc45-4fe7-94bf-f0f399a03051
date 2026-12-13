// Etiquetado comun del modulo de observabilidad. Centraliza la convencion
// proyecto-entorno-servicio para que la alarma sea identificable en consola,
// reportes de costo y politicas de gobierno.

locals {
  name_prefix = "${var.project_name}-${var.environment}-${var.service_name}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Service     = var.service_name
    ManagedBy   = "terraform"
  }

  // Las etiquetas del llamador se colocan primero: las obligatorias siempre
  // prevalecen y ningun entorno puede alterar la propiedad del recurso.
  merged_tags = merge(var.additional_tags, local.common_tags)

  alarm_name = "${local.name_prefix}-status-check-failed"

  alarm_description = "Falla de comprobacion de estado de la instancia ${var.instance_id} del servicio ${var.service_name} en ${var.environment}. Revisa el estado de la instancia EC2, su red y el volumen raiz antes de escalar el incidente."
}