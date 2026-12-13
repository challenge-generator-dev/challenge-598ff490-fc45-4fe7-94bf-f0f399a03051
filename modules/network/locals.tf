locals {
  name_prefix = "${var.project_name}-${var.environment}-${var.service_name}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Service     = var.service_name
    ManagedBy   = "terraform"
  }

  merged_tags = merge(var.additional_tags, local.common_tags)

  vpc_name = "${local.name_prefix}-vpc"

  network_facts = {
    cidr_block      = var.vpc_cidr
    network_address = cidrhost(var.vpc_cidr, 0)
    netmask         = cidrnetmask(var.vpc_cidr)
    prefix_length   = tonumber(split("/", var.vpc_cidr)[1])
    dns_support     = var.enable_dns_support
    dns_hostnames   = var.enable_dns_hostnames
  }
}