# Salidas operativas del aprovisionamiento. Se exponen unicamente datos no sensibles
# que permiten verificar el despliegue y encadenar otros componentes del stack.

output "availability_zone_names" {
  description = "Nombres de las zonas de disponibilidad utilizables descubiertas para el servicio."
  value       = module.discovery.availability_zone_names
}

output "availability_zone_ids" {
  description = "Identificadores de zona asociados a los nombres descubiertos, utiles para correlacionar capacidad entre cuentas."
  value       = module.discovery.availability_zone_ids
}

output "vpc_id" {
  description = "Identificador de la VPC donde se aprovisiona el servicio de notificaciones."
  value       = module.network.vpc_id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR principal asociado a la VPC del servicio."
  value       = module.network.vpc_cidr_block
}

output "subnet_ids" {
  description = "Identificadores de las subredes privadas creadas, uno por cada par CIDR-zona compuesto."
  value       = module.subnets.subnet_ids
}

output "subnet_ids_by_zone_name" {
  description = "Mapa de identificadores de subred indexado por nombre de zona, para ubicar capacidad por zona."
  value       = module.subnets.subnet_ids_by_zone_name
}

output "security_group_id" {
  description = "Identificador del grupo de seguridad que restringe el trafico de la instancia del servicio."
  value       = module.security.security_group_id
}

output "security_group_name" {
  description = "Nombre asignado al grupo de seguridad del servicio."
  value       = module.security.security_group_name
}

output "instance_id" {
  description = "Identificador de la instancia de computo aprovisionada para el servicio."
  value       = module.compute.instance_id
}

output "instance_private_ip" {
  description = "Direccion IP privada de la instancia; el servicio no recibe direccion publica."
  value       = module.compute.private_ip
}

output "instance_availability_zone" {
  description = "Zona de disponibilidad donde quedo ubicada la instancia del servicio."
  value       = module.compute.availability_zone
}

output "status_alarm_arn" {
  description = "ARN de la alarma de comprobacion de estado asociada a la instancia."
  value       = module.observability.status_alarm_arn
}

output "status_alarm_name" {
  description = "Nombre de la alarma de comprobacion de estado del servicio."
  value       = module.observability.status_alarm_name
}