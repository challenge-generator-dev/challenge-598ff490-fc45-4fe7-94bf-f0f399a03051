# Red base del servicio de notificaciones. El CIDR se valida en dos capas:
# sintaxis IPv4 y prefijo dentro del rango /16-/28 que AWS admite para una VPC.
resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}