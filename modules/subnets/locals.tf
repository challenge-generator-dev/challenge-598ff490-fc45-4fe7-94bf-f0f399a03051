locals {
  name_prefix        = "${var.project_name}-${var.environment}-${var.service_name}"
  subnet_name_prefix = "${local.name_prefix}-subnet"

  governance_tags = {
    Project     = var.project_name
    Environment = var.environment
    Service     = var.service_name
    ManagedBy   = "Terraform"
  }

  # Las etiquetas del llamador se incorporan primero. El segundo mapa prevalece
  # para que Project, Environment, Service y ManagedBy sean siempre consistentes.
  common_tags = merge(
    var.additional_tags,
    local.governance_tags
  )
}