# Valores del entorno de desarrollo del servicio de notificaciones.
#
# Red minima multizona: dos zonas de disponibilidad y una subred privada por
# zona dentro de 10.20.0.0/16. El servicio solo acepta trafico del puerto 8080
# originado dentro de la VPC; la salida se limita a HTTPS desde el modulo de
# seguridad. No se asignan IP publicas ni se permiten credenciales en este
# archivo: la autenticacion AWS se delega al entorno de ejecucion.

project_name = "pragma-notifications"
environment  = "dev"
service_name = "notifications"
aws_region   = "us-east-1"

vpc_cidr               = "10.20.0.0/16"
min_availability_zones = 2
private_subnet_cidrs   = ["10.20.1.0/24", "10.20.2.0/24"]

enable_dns_support   = true
enable_dns_hostnames = true

service_port          = 8080
allowed_ingress_cidrs = ["10.20.0.0/16"]
health_check_path     = "/health"

instance_type           = "t3.micro"
allowed_instance_types  = ["t3.micro", "t3.small"]
root_volume_size_gb     = 20
enable_detailed_monitoring = true

# Alarmas sin acciones externas: hasta configurar un ARN de SNS (u otro
# destino soportado) no se adjuntan acciones de alarma ni de recuperacion.
# Los umbrales y periodos quedan listos para conectar esa integracion.
alarm_cpu_threshold                 = 80
alarm_evaluation_periods            = 2
alarm_period_seconds                = 300
alarm_treat_missing_data            = "missing"
alarm_status_check_failed_threshold = 1

additional_tags = {
  CostCenter = "platform-dev"
  Owner      = "team-notifications"
}