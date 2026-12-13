locals {
  zones_in_input_order = [
    for zone in var.availability_zones : {
      name    = zone.name
      zone_id = zone.id
    }
  ]
}

output "subnet_ids" {
  description = "IDs de las subredes en el mismo orden de las zonas recibidas, para conservar una correspondencia estable con los CIDR de entrada."
  value = [
    for zone in local.zones_in_input_order :
    aws_subnet.notifications[zone.zone_id].id
  ]
}

output "subnet_ids_by_zone_id" {
  description = "Mapa de IDs de subred indexado por el identificador unico de zona, util para consumidores que no dependen del nombre regional."
  value = {
    for zone in local.zones_in_input_order :
    zone.zone_id => aws_subnet.notifications[zone.zone_id].id
  }
}

output "subnet_ids_by_zone_name" {
  description = "Mapa de IDs de subred indexado por el nombre de la zona de disponibilidad dentro de la region configurada."
  value = {
    for zone in local.zones_in_input_order :
    zone.name => aws_subnet.notifications[zone.zone_id].id
  }
}