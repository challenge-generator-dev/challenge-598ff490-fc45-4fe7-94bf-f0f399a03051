# Una subred por par CIDR-zona. La clave de for_each es la zona, nunca el
# indice de la lista, de modo que agregar un par no reordena ni reemplaza
# las subredes existentes.
locals {
  subnet_by_zone = {
    for index, cidr in var.subnet_cidrs :
    var.availability_zones[index] => cidr
    if index < length(var.availability_zones)
  }

  zone_keys_are_names = {
    for zone in var.availability_zones :
    zone => can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+[a-z]$", zone))
  }
}

resource "aws_subnet" "notifications" {
  # TODO(reto): implementa este bloque
}