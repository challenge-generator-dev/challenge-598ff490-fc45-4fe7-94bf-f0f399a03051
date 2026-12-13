# Salidas del modulo de seguridad. La interfaz publica se limita a los
# identificadores que los modulos consumidores necesitan para asociar el
# grupo de seguridad, sin exponer detalles internos de sus reglas.

output "security_group_id" {
  description = "Identificador del grupo de seguridad del servicio, utilizado por el modulo de computo para asociarlo a la instancia."
  value       = aws_security_group.notifications.id
}

output "security_group_name" {
  description = "Nombre del grupo de seguridad, util para consultar la configuracion aplicada por entorno."
  value       = aws_security_group.notifications.name
}