# Salidas del modulo de observabilidad.
#
# La alarma de comprobacion de estado se define en status_alarm.tf; aqui solo
# se publican sus identificadores para que el modulo raiz los exponga y para
# que la verificacion operativa (fase 3) pueda consultarlos sin conocer el
# detalle interno del recurso.

output "alarm_arn" {
  description = "ARN de la alarma de comprobacion de estado de la instancia del servicio de notificaciones. Se usa para adjuntar acciones de notificacion o integraciones externas en entornos reales."
  value       = aws_cloudwatch_metric_alarm.notifications_status.arn
}

output "alarm_name" {
  description = "Nombre de la alarma de comprobacion de estado, util para localizarla en CloudWatch y validar que el aprovisionamiento la creo con la convencion de nombres esperada."
  value       = aws_cloudwatch_metric_alarm.notifications_status.alarm_name
}

# Alias con prefijo explicito para consumidores que distinguen varias alarmas.
output "status_alarm_arn" {
  description = "Alias de alarm_arn. Permite referenciar la alarma por su significado (status check) sin acoplarse al nombre corto de la salida."
  value       = aws_cloudwatch_metric_alarm.notifications_status.arn
}

output "status_alarm_name" {
  description = "Alias de alarm_name. Facilita la automatizacion de verificaciones posteriores al despliegue sin duplicar la definicion de la alarma."
  value       = aws_cloudwatch_metric_alarm.notifications_status.alarm_name
}