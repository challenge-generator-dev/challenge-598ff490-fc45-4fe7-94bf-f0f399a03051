# Composicion del modulo raiz. Cada capacidad vive en su propio modulo y aqui solo
# se conectan las salidas de una etapa con las entradas de la siguiente:
# descubrimiento de zonas -> red -> subredes -> seguridad -> computo -> observabilidad.

module "discovery" {
  source = "./modules/discovery"

  expected_region        = var.aws_region
  min_availability_zones = var.min_availability_zones
}

module "network" {
  source = "./modules/network"

  project_name         = var.project_name
  environment          = var.environment
  service_name         = var.service_name
  vpc_cidr             = var.vpc_cidr
  enable_dns_support   = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames
  additional_tags      = var.additional_tags
}

module "subnets" {
  source = "./modules/subnets"

  vpc_id       = module.network.vpc_id
  subnet_cidrs = var.private_subnet_cidrs
  availability_zones = [
    for name, id in module.discovery.availability_zone_ids_by_name : {
      id   = id
      name = name
    }
  ]
  project_name    = var.project_name
  environment     = var.environment
  service_name    = var.service_name
  additional_tags = var.additional_tags
}

module "security" {
  source = "./modules/security"

  project_name          = var.project_name
  environment           = var.environment
  service_name          = var.service_name
  vpc_id                = module.network.vpc_id
  service_port          = var.service_port
  allowed_ingress_cidrs = var.allowed_ingress_cidrs
  additional_tags       = var.additional_tags
}

module "compute" {
  source = "./modules/compute"

  project_name               = var.project_name
  environment                = var.environment
  service_name               = var.service_name
  instance_type              = var.instance_type
  allowed_instance_types     = var.allowed_instance_types
  subnet_id                  = module.subnets.subnet_ids[0]
  security_group_ids         = [module.security.security_group_id]
  root_volume_size_gb        = var.root_volume_size_gb
  enable_detailed_monitoring = var.enable_detailed_monitoring
  additional_tags            = var.additional_tags
}

module "observability" {
  source = "./modules/observability"

  project_name                        = var.project_name
  environment                         = var.environment
  service_name                        = var.service_name
  instance_id                         = module.compute.instance_id
  alarm_evaluation_periods            = var.alarm_evaluation_periods
  alarm_period_seconds                = var.alarm_period_seconds
  alarm_status_check_failed_threshold = var.alarm_status_check_failed_threshold
  alarm_treat_missing_data            = var.alarm_treat_missing_data
  alarm_cpu_threshold                 = var.alarm_cpu_threshold
  enable_detailed_monitoring          = var.enable_detailed_monitoring
  additional_tags                     = var.additional_tags
}

# Verificacion de capacidad multizona: la raiz no crea las subredes, pero comprueba
# que el conjunto compuesto cubre el minimo de zonas solicitado y que cada CIDR
# configurado termino asociado a una subred en una zona distinta.
check "multizone_subnet_capacity" {
  assert {
    condition     = length(module.discovery.availability_zone_names) >= var.min_availability_zones
    error_message = "El descubrimiento entrego menos zonas utilizables que min_availability_zones: no hay capacidad para una red multizona."
  }

  assert {
    condition     = length(var.private_subnet_cidrs) <= length(module.discovery.availability_zone_names)
    error_message = "Hay mas CIDR privados configurados que zonas utilizables: cada subred requiere una zona de disponibilidad distinta."
  }

  assert {
    condition     = length(module.subnets.subnet_ids) == length(var.private_subnet_cidrs)
    error_message = "La cantidad de subredes aprovisionadas no coincide con la cantidad de CIDR privados configurados."
  }

  assert {
    condition     = length(module.subnets.subnet_ids) >= var.min_availability_zones
    error_message = "La red compuesta no alcanza el minimo de zonas de disponibilidad solicitado para el servicio."
  }
}