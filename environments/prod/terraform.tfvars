# Valores del entorno de produccion del servicio de notificaciones.
#
# Tres zonas de disponibilidad con una subred privada por zona dentro de
# 10.30.0.0/16. El ingreso al puerto 8080 queda restringido al CIDR de la VPC
# y la salida se limita a HTTPS desde el modulo de seguridad. La instancia se
# mantiene sin IP publica, con IMDSv2 y con el volumen raiz cifrado que exige
# el modulo de computo; aqui solo se dimensiona ese volumen.

project_name = "pragma-notifications"
environment  = "prod"
service_name = "notifications"
aws_region   = "us-east-1"

vpc_cidr               = "10.30.0.0/16"
min_availability_zones = 3
private_subnet_cidrs   = ["10.30.1.0/24", "10.30.2.0/24", "10.30.3.0/24"]

enable_dns_support   = true
enable_dns_hostnames = true

service_port          = 8080
allowed_ingress_cidrs = ["10.30.0.0/16"]
health_check_path     = "/health"

# Lista de tipos permitidos mas amplia para absorber crecimiento sin cambiar
# el modulo; el tipo efectivo sigue validandose contra esta lista.
instance_type           = "t3.medium"
allowed_instance_types  = ["t3.small", "t3.medium", "t3.large"]
root_volume_size_gb     = 50
enable_detailed_monitoring = true

# Evaluacion mas estricta en produccion: tres periodos consecutivos antes de
# disparar la alarma de CPU y tratamiento explicito de datos faltantes.
# Las acciones externas se conectan solo cuando exista un ARN de destino
# aprobado; no se incluyen secretos ni credenciales en el tfvars.
alarm_cpu_threshold                 = 75
alarm_evaluation_periods            = 3
alarm_period_seconds                = 300
alarm_treat_missing_data            = "missing"
alarm_status_check_failed_threshold = 1

additional_tags = {
  CostCenter         = "platform-prod"
  Owner              = "team-notifications"
  DataClassification = "internal"
}