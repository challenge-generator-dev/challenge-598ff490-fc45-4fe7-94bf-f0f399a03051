output "instance_id" {
  description = "Identificador unico de la instancia EC2 que ejecuta el servicio de notificaciones. Permite correlacionar el recurso aprovisionado con la observabilidad, las verificaciones operativas y las evidencias del despliegue."
  value       = aws_instance.notifications.id
}

output "private_ip" {
  description = "Direccion IPv4 privada asignada a la instancia dentro de la subred del servicio. Se publica para comprobaciones internas de conectividad sin habilitar acceso directo desde Internet ni exposición pública del servicio."
  value       = aws_instance.notifications.private_ip
}

output "availability_zone" {
  description = "Zona de disponibilidad efectiva en la que quedo ubicada la instancia. Su valor permite confirmar la ubicación del computo dentro de la arquitectura multizona y documentar la verificación posterior al aprovisionamiento."
  value       = aws_instance.notifications.availability_zone
}