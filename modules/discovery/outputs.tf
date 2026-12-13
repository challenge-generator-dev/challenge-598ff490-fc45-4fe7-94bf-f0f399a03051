output "usable_zones" {
  description = "Zonas de disponibilidad disponibles y utilizables por la cuenta, ordenadas por nombre. Cada elemento conserva el identificador estable de la zona y su nombre para componer subredes sin depender del orden devuelto por AWS."
  value       = local.usable_zones
}

output "availability_zones" {
  description = "Coleccion de zonas utilizables con los atributos id y name. Se expone como contrato principal para los modulos que necesitan emparejar cada zona con un bloque CIDR."
  value       = local.usable_zones
}

output "availability_zone_names" {
  description = "Nombres de las zonas utilizables en el mismo orden de usable_zones. La correspondencia posicional con availability_zone_ids permite validar la cardinalidad antes de crear subredes."
  value       = [for zone in local.usable_zones : zone.name]
}

output "availability_zone_ids" {
  description = "Identificadores estables de las zonas utilizables, en correspondencia uno a uno con availability_zone_names. Estos identificadores evitan que una subred cambie de zona fisica al reordenarse la respuesta del proveedor."
  value       = [for zone in local.usable_zones : zone.id]
}

output "availability_zone_ids_by_name" {
  description = "Mapa que relaciona cada nombre de zona con su identificador estable. Permite consultar la capacidad por nombre sin reconstruir la asociacion ni recorrer las listas en paralelo."
  value       = local.availability_zone_ids_by_name
}