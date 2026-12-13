locals {
  name_prefix         = "${var.project_name}-${var.environment}-${var.service_name}"
  security_group_name = "${local.name_prefix}-sg"

  common_tags = merge(
    var.additional_tags,
    {
      Project     = var.project_name
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
    }
  )

  security_group_tags = merge(
    local.common_tags,
    {
      Name      = local.security_group_name
      Component = "security"
    }
  )
}