output "vpc_id" {
  description = "Identificador de la VPC del servicio. Los modulos de subredes, seguridad y cualquier recurso que deba unirse a esta red consumen este valor en lugar de reconstruir el nombre del recurso."
  value       = aws_vpc.notifications.id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR IPv4 confirmado por AWS para la VPC. Se utiliza para validar que los direccionamientos de subredes propuestos pertenecen al rango de red y no se solapan fuera de sus limites."
  value       = aws_vpc.notifications.cidr_block
}

output "vpc_cidr" {
  description = "Alias del bloque CIDR de la VPC para mantener un contrato uniforme con las variables de entrada de los modulos dependientes. El valor proviene del recurso creado, no de una suposicion sobre la variable recibida."
  value       = aws_vpc.notifications.cidr_block
}