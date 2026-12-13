# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/discovery/availability_zones.tf` — La pieza p1 (Descubrimiento y validación de capacidad multizona, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/vpc.tf` — La pieza p2 (Definición de red base y validación de CIDR, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/subnets/subnets.tf` — La pieza p3 (Diseño de subredes multizona con direccionamiento estable, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/security/security_group.tf` — La pieza p4 (Segmentación de red y aplicación de mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/compute/instance.tf` — La pieza p5 (Aprovisionamiento de cómputo privado y endurecido, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/observability/status_alarm.tf` — La pieza p6 (Verificación observable y validación de alarmas, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/discovery init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/observability init -backend=false && terraform -chdir=modules/security init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/discovery validate && terraform -chdir=modules/network validate && terraform -chdir=modules/observability validate && terraform -chdir=modules/security validate && terraform -chdir=modules/subnets validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform (corrida e2e agente-2)

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de Infraestructura con Terraform
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración Inicial — objetivo: Configurar el entorno de Terraform y definir la estructura básica del proyecto. — entregable (NO resolver): Proyecto de Terraform configurado con estructura básica y recursos identificados.
- Fase 2: Definición de la Infraestructura — objetivo: Definir la red y el computo necesarios para el servicio de notificaciones en Terraform. — entregable (NO resolver): Definición de la red y el computo en Terraform.
- Fase 3: Aprovisionamiento y Verificación — objetivo: Aprovisionar la infraestructura definida y verificar su correcto funcionamiento. — entregable (NO resolver): Infraestructura de red, cómputo y verificación aprovisionada mediante un apply de prueba reproducible, con evidencia versionada del proceso.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: variables.tf ===
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "project_name" {
  description = "Nombre corto del proyecto. Forma el prefijo de todos los recursos junto con el entorno y el servicio."
  type        = string
  default     = "pragma-notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno de despliegue. Solo se permiten valores controlados para evitar estados y nombres de recursos inconsistentes."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Nombre logico del servicio de notificaciones que se aprovisiona."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras, numeros o guiones."
  }
}

variable "aws_region" {
  description = "Region de AWS donde se descubren las zonas y se aprovisiona la infraestructura."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+$", var.aws_region))
    error_message = "aws_region debe tener un formato valido, por ejemplo us-east-1 o eu-west-2."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 principal de la VPC. Se restringe a prefijos que dejan capacidad para subredes por zona."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un bloque CIDR valido que Terraform pueda interpretar con cidrhost."
  }

  validation {
    condition     = can(regex("^([0-9]{1,3}[.]){3}[0-9]{1,3}/(1[6-9]|2[0-4])$", var.vpc_cidr))
    error_message = "vpc_cidr debe ser IPv4 y usar un prefijo seguro entre /16 y /24."
  }
}

variable "min_availability_zones" {
  description = "Cantidad minima de zonas de disponibilidad que debe descubrir el modulo de discovery para habilitar alta disponibilidad."
  type        = number
  default     = 2

  validation {
    condition     = var.min_availability_zones >= 2 && var.min_availability_zones <= 6 && floor(var.min_availability_zones) == var.min_availability_zones
    error_message = "min_availability_zones debe ser un entero entre 2 y 6; la arquitectura exige al menos dos zonas."
  }
}

variable "private_subnet_cidrs" {
  description = "Bloques CIDR privados, uno por zona de disponibilidad. El modulo de subredes los indexa por identificador de zona, nunca por posicion."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  nullable    = false

  validation {
    condition = (
      length(var.private_subnet_cidrs) >= 2 &&
      length(var.private_subnet_cidrs) == length(distinct(var.private_subnet_cidrs)) &&
      alltrue([
        for cidr in var.private_subnet_cidrs :
        can(cidrhost(cidr, 0)) && can(regex("^([0-9]{1,3}[.]){3}[0-9]{1,3}/(1[6-9]|2[0-8])$", cidr))
      ])
    )
    error_message = "private_subnet_cidrs debe contener al menos dos CIDR IPv4 unicos y validos, con prefijos entre /16 y /28."
  }
}

variable "enable_dns_support" {
  description = "Habilita la resolucion DNS dentro de la VPC."
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Habilita nombres DNS para los recursos de la VPC. No implica asignacion de IP publica."
  type        = bool
  default     = true
}

variable "service_port" {
  description = "Puerto TCP en el que el servicio de notificaciones recibe trafico interno."
  type        = number
  default     = 8080

  validation {
    condition     = var.service_port >= 1 && var.service_port <= 65535 && floor(var.service_port) == var.service_port
    error_message = "service_port debe ser un entero entre 1 y 65535."
  }
}

variable "allowed_ingress_cidrs" {
  description = "Origenes privados autorizados para invocar el servicio. Se prohiben explicitamente los rangos abiertos de Internet."
  type        = list(string)
  default     = ["10.0.0.0/8"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_ingress_cidrs) >= 1 &&
      alltrue([
        for cidr in var.allowed_ingress_cidrs :
        can(cidrhost(cidr, 0)) && cidr != "0.0.0.0/0" && cidr != "::/0"
      ])
    )
    error_message = "allowed_ingress_cidrs debe contener CIDR validos y no puede incluir 0.0.0.0/0 ni ::/0."
  }
}

variable "health_check_path" {
  description = "Ruta HTTP que expone el estado de salud del servicio de notificaciones."
  type        = string
  default     = "/health"
  nullable    = false

  validation {
    condition     = can(regex("^/[A-Za-z0-9/_-]*$", var.health_check_path))
    error_message = "health_check_path debe iniciar con / y contener unicamente caracteres validos de ruta."
  }
}

variable "instance_type" {
  description = "Tipo de instancia para el computo del servicio. Debe pertenecer a la lista permitida del entorno."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*[.][a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener un formato valido, por ejemplo t3.micro o m5.large."
  }
}

variable "allowed_instance_types" {
  description = "Lista permitida de tipos de instancia por entorno. Limita el costo y evita familias no aprobadas."
  type        = list(string)
  default     = ["t3.micro", "t3.small", "t3.medium"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_instance_types

// === ARCHIVO: modules/discovery/variables.tf ===
variable "expected_region" {
  description = "Region en la que se espera descubrir las zonas de disponibilidad. Permite contrastar el descubrimiento con la configuracion del entorno."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+$", var.expected_region))
    error_message = "expected_region debe tener un formato de region AWS valido, por ejemplo us-east-1 o eu-west-2."
  }
}

variable "min_availability_zones" {
  description = "Cantidad minima de zonas utilizables que el descubrimiento debe encontrar antes de componer la red multizona."
  type        = number
  default     = 2

  validation {
    condition     = var.min_availability_zones >= 2 && floor(var.min_availability_zones) == var.min_availability_zones
    error_message = "min_availability_zones debe ser un entero mayor o igual que 2: una sola zona no satisface la arquitectura."
  }
}

variable "exclude_zone_names" {
  description = "Zonas que se excluyen del descubrimiento, por ejemplo cuando no soportan el tipo de computo requerido."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = (
      length(var.exclude_zone_names) == length(distinct(var.exclude_zone_names)) &&
      alltrue([
        for zone_name in var.exclude_zone_names :
        can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+[a-z]$", zone_name))
      ])
    )
    error_message = "exclude_zone_names debe contener nombres de zona unicos y validos, por ejemplo us-east-1a."
  }
}

// === ARCHIVO: modules/network/variables.tf ===
variable "project_name" {
  description = "Proyecto al que pertenece la red. Se utiliza en la etiqueta comun Project y en el prefijo de nombres."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno desplegado dentro de la VPC."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio que consume la red, incluido en las etiquetas y en el nombre de la VPC."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras, numeros o guiones."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 principal de la VPC. Las subredes del servicio se derivan dentro de este rango."
  type        = string
  nullable    = false

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un CIDR valido: cidrhost no puede calcular una direccion dentro del bloque."
  }

  validation {
    condition     = can(regex("^([0-9]{1,3}[.]){3}[0-9]{1,3}/(1[6-9]|2[0-4])$", var.vpc_cidr))
    error_message = "vpc_cidr debe ser IPv4 con un prefijo seguro entre /16 y /24 para permitir subredes por zona."
  }
}

variable "enable_dns_support" {
  description = "Controla el soporte de resolucion DNS de la VPC."
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Controla la asignacion de nombres DNS internos. No habilita exposicion publica de la instancia."
  type        = bool
  default     = true
}

variable "additional_tags" {
  description = "Etiquetas complementarias de costo o propiedad. Las etiquetas comunes se aplican despues para que no puedan ser reemplazadas."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = length(setintersection(keys(var.additional_tags), ["Project", "Environment", "Service", "ManagedBy"])) == 0
    error_message = "additional_tags no puede redefinir las etiquetas obligatorias Project, Environment, Service o ManagedBy."
  }
}

// === ARCHIVO: modules/network/locals.tf ===
locals {
  name_prefix = "${var.project_name}-${var.environment}-${var.service_name}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Service     = var.service_name
    ManagedBy   = "terraform"
  }

  merged_tags = merge(var.additional_tags, local.common_tags)

  vpc_name = "${local.name_prefix}-vpc"

  network_facts = {
    cidr_block      = var.vpc_cidr
    network_address = cidrhost(var.vpc_cidr, 0)
    netmask         = cidrnetmask(var.vpc_cidr)
    prefix_length   = tonumber(split("/", var.vpc_cidr)[1])
    dns_support     = var.enable_dns_support
    dns_hostnames   = var.enable_dns_hostnames
  }
}

// === ARCHIVO: modules/discovery/availability_zones.tf ===
# Descubre unicamente zonas utilizables por la cuenta: estado available y
# opt-in opted-in u opt-in-not-required. names y zone_ids se devuelven en
# paralelo, de modo que names[i] conserva la correspondencia con zone_ids[i].
data "aws_availability_zones" "available" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/network/vpc.tf ===
# Red base del servicio de notificaciones. El CIDR se valida en dos capas:
# sintaxis IPv4 y prefijo dentro del rango /16-/28 que AWS admite para una VPC.
resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/subnets/subnets.tf ===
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

// === ARCHIVO: modules/security/security_group.tf ===
# Minimo privilegio: una regla de entrada por origen autorizado, sin
# exposicion abierta, y salida construida desde la configuracion del servicio.
resource "aws_security_group" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/compute/instance.tf ===
resource "aws_instance" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/observability/status_alarm.tf ===
resource "aws_cloudwatch_metric_alarm" "notifications_status" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
# El proveedor simulado representa la respuesta de AWS ya filtrada por
# state=available y opt-in-status. Los filtros de la pieza son los que
# producen ese resultado en un entorno real; las pruebas fijan el contrato
# observable de nombres, identificadores y capacidad minima.
mock_provider "aws" {
  mock_data "aws_availability_zones" {
    defaults = {
      names    = ["us-east-1a", "us-east-1b", "us-east-1c"]
      zone_ids = ["use1-az1", "use1-az2", "use1-az3"]
    }
  }
}

run "zonas_disponibles_descubiertas" {
  command = plan

  module {
    source = "../../modules/discovery"
  }

  variables {
    expected_region        = "us-east-1"
    min_availability_zones = 2
    exclude_zone_names     = ["us-east-1c"]
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names    = ["us-east-1a", "us-east-1b"]
      zone_ids = ["use1-az1", "use1-az2"]
    }
  }

  assert {
    condition     = jsonencode(data.aws_availability_zones.available.names) == jsonencode(["us-east-1a", "us-east-1b"])
    error_message = "Solo deben exponerse las zonas available cuyo opt-in sea opted-in u opt-in-not-required."
  }

  assert {
    condition     = jsonencode(data.aws_availability_zones.available.zone_ids) == jsonencode(["use1-az1", "use1-az2"])
    error_message = "Debe conservarse la correspondencia entre cada nombre de zona y su identificador."
  }
}

run "minimo_multizona_cumplido" {
  command = plan

  module {
    source = "../../modules/discovery"
  }

  variables {
    expected_region        = "us-east-1"
    min_availability_zones = 2
    exclude_zone_names     = []
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names    = ["us-east-1a", "us-east-1b"]
      zone_ids = ["use1-az1", "use1-az2"]
    }
  }

  assert {
    condition     = length(data.aws_availability_zones.available.names) >= 2
    error_message = "Con al menos dos zonas utilizables la postcondicion debe permitir componer la red multizona."
  }

  assert {
    condition     = length(data.aws_availability_zones.available.zone_ids) == length(data.aws_availability_zones.available.names)
    error_message = "Cada zona expuesta debe tener su identificador correspondiente."
  }
}

run "capacidad_multizona_insuficiente" {
  command = plan

  module {
    source = "../../modules/discovery"
  }

  variables {
    expected_region        = "us-east-1"
    min_availability_zones = 2
    exclude_zone_names     = []
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names    = ["us-east-1a"]
      zone_ids = ["use1-az1"]
    }
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}

run "sin_zonas_disponibles" {
  command = plan

  module {
    source = "../../modules/discovery"
  }

  variables {
    expected_region        = "us-east-1"
    min_availability_zones = 2
    exclude_zone_names     = []
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names    = []
      zone_ids = []
    }
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {}

run "vpc_con_red_y_etiquetas_validas" {
  command = apply

  module {
    source = "../../modules/network"
  }

  variables {
    project_name         = "pragma-notifications"
    environment          = "dev"
    service_name         = "notifications"
    vpc_cidr             = "10.20.0.0/16"
    enable_dns_support   = true
    enable_dns_hostnames = true
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe planificarse y aplicarse con el CIDR solicitado."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support && aws_vpc.notifications.enable_dns_hostnames
    error_message = "La VPC debe conservar habilitados el soporte y los nombres DNS."
  }

  assert {
    condition = (
      aws_vpc.notifications.tags["Project"] == "pragma-notifications" &&
      aws_vpc.notifications.tags["Environment"] == "dev" &&
      aws_vpc.notifications.tags["Service"] == "notifications"
    )
    error_message = "La VPC debe conservar las etiquetas comunes de proyecto, entorno y servicio."
  }
}

run "segundo_plan_vpc_sin_cambios" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    project_name         = "pragma-notifications"
    environment          = "dev"
    service_name         = "notifications"
    vpc_cidr             = "10.20.0.0/16"
    enable_dns_support   = true
    enable_dns_hostnames = true
  }

  assert {
    condition = (
      aws_vpc.notifications.cidr_block == "10.20.0.0/16" &&
      aws_vpc.notifications.enable_dns_support &&
      aws_vpc.notifications.enable_dns_hostnames &&
      aws_vpc.notifications.tags["Project"] == "pragma-notifications"
    )
    error_message = "Un segundo plan con las mismas entradas debe conservar la configuración aplicada de la VPC."
  }
}

run "cidr_malformado_rechazado" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    project_name = "pragma-notifications"
    environment  = "dev"
    service_name = "notifications"
    vpc_cidr     = "10.20.0.0/33"
  }

  expect_failures = [var.vpc_cidr]
}

run "prefijo_fuera_de_rango_rechazado" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    project_name = "pragma-notifications"
    environment  = "dev"
    service_name = "notifications"
    vpc_cidr     = "10.20.0.0/25"
  }

  expect_failures = [var.vpc_cidr]
}

run "subredes_repartidas_por_zona" {
  command = apply

  module {
    source = "../../modules/subnets"
  }

  variables {
    project_name       = "pragma-notifications"
    environment        = "dev"
    service_name       = "notifications"
    vpc_id             = "vpc-0123456789abcdef0"
    subnet_cidrs       = ["10.20.1.0/24", "10.20.2.0/24"]
    availability_zones = ["us-east-1a", "us-east-1b"]
  }

  assert {
    condition     = length(aws_subnet.notifications) == 2
    error_message = "Deben crearse dos subredes para los dos pares CIDR-zona."
  }

  assert {
    condition = (
      aws_subnet.notifications["us-east-1a"].vpc_id == "vpc-0123456789abcdef0" &&
      aws_subnet.notifications["us-east-1a"].cidr_block == "10.20.1.0/24" &&
      aws_subnet.notifications["us-east-1a"].availability_zone == "us-east-1a" &&
      aws_subnet.notifications["us-east-1b"].vpc_id == "vpc-0123456789abcdef0" &&
      aws_subnet.notifications["us-east-1b"].cidr_block == "10.20.2.0/24" &&
      aws_subnet.notifications["us-east-1b"].availability_zone == "us-east-1b"
    )
    error_message = "Cada subred debe conservar la VPC, el CIDR y la zona de su par correspondiente."
  }

  assert {
    condition = (
      aws_subnet.notifications["us-east-1a"].tags["Project"] == "pragma-notifications" &&
      aws_subnet.notifications["us-east-1b"].tags["Service"] == "notifications"
    )
    error_message = "Las subredes deben recibir las etiquetas comunes."
  }
}

run "ampliacion_conserva_subredes_existentes" {
  command = plan

  module {
    source = "../../modules/subnets"
  }

  variables {
    project_name       = "pragma-notifications"
    environment        = "dev"
    service_name       = "notifications"
    vpc_id             = "vpc-0123456789abcdef0"
    subnet_cidrs       = ["10.20.1.0/24", "10.20.2.0/24", "10.20.3.0/24"]
    availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]
  }

  assert {
    condition     = length(aws_subnet.notifications) == 3
    error_message = "La ampliación debe producir tres subredes."
  }

  assert {
    condition = (
      aws_subnet.notifications["us-east-1a"].cidr_block == "10.20.1.0/24" &&
      aws_subnet.notifications["us-east-1b"].cidr_block == "10.20.2.0/24" &&
      aws_subnet.notifications["us-east-1c"].cidr_block == "10.20.3.0/24"
    )
    error_message = "Las claves por zona deben conservar las subredes existentes y agregar únicamente la nueva zona."
  }
}

run "cantidades_cidr_y_zonas_desalineadas" {
  command = plan

  module {
    source = "../../modules/subnets"
  }

  variables {
    project_name       = "pragma-notifications"
    environment        = "dev"
    service_name       = "notifications"
    vpc_id             = "vpc-0123456789abcdef0"
    subnet_cidrs       = ["10.20.1.0/24", "10.20.2.0/24", "10.20.3.0/24"]
    availability_zones = ["us-east-1a", "us-east-1b"]
  }

  expect_failures = [aws_subnet.notifications]
}

run "cidr_duplicado_rechazado" {
  command = plan

  module {
    source = "../../modules/subnets"
  }

  variables {
    project_name       = "pragma-notifications"
    environment        = "dev"
    service_name       = "notifications"
    vpc_id             = "vpc-0123456789abcdef0"
    subnet_cidrs       = ["10.20.1.0/24", "10.20.1.0/24"]
    availability_zones = ["us-east-1a", "us-east-1b"]
  }

  expect_failures = [aws_subnet.notifications]
}

run "reglas_de_minimo_privilegio" {
  command = plan

  module {
    source = "../../modules/security"
  }

  variables {
    project_name         = "pragma-notifications"
    environment          = "dev"
    service_name         = "notifications"
    vpc_id               = "vpc-0123456789abcdef0"
    service_port         = 8080
    allowed_ingress_cidrs = ["10.0.0.0/8"]
  }

  assert {
    condition = (
      length(aws_security_group.notifications.ingress) == 1 &&
      alltrue([
        for rule in aws_security_group.notifications.ingress :
        rule.protocol == "tcp" && rule.from_port == 8080 && rule.to_port == 8080
      ]) &&
      toset(flatten([
        for rule in aws_security_group.notifications.ingress : rule.cidr_blocks
      ])) == toset(["10.0.0.0/8"])
    )
    error_message = "La entrada debe limitarse a TCP 8080 desde los CIDR autorizados, sin reglas adicionales."
  }

  assert {
    condition     = length(aws_security_group.notifications.egress) == length(var.egress_rules)
    error_message = "Las reglas de salida deben corresponder exactamente con la configuración declarada."
  }
}

run "reglas_documentadas" {
  command = plan

  module {
    source = "../../modules/security"
  }

  variables {
    project_name         = "pragma-notifications"
    environment          = "dev"
    service_name         = "notifications"
    vpc_id               = "vpc-0123456789abcdef0"
    service_port         = 8080
    allowed_ingress_cidrs = ["10.0.0.0/8"]
  }

  assert {
    condition = (
      alltrue([
        for rule in aws_security_group.notifications.ingress :
        rule.description != null && trimspace(rule.description) != ""
      ]) &&
      alltrue([
        for rule in aws_security_group.notifications.egress :
        rule.description != null && trimspace(rule.description) != ""
      ])
    )
    error_message = "Toda regla de entrada y salida debe incluir una descripción no vacía."
  }

  assert {
    condition = (
      aws_security_group.notifications.tags["Project"] == "pragma-notifications" &&
      aws_security_group.notifications.tags["Environment"] == "dev" &&
      aws_security_group.notifications.tags["Service"] == "notifications"
    )
    error_message = "El grupo de seguridad debe conservar las etiquetas comunes."
  }
}

run "puerto_invalido_rechazado" {
  command = plan

  module {
    source = "../../modules/security"
  }

  variables {
    project_name         = "pragma-notifications"
    environment          = "dev"
    service_name         = "notifications"
    vpc_id               = "vpc-0123456789abcdef0"
    service_port         = 0
    allowed_ingress_cidrs = ["10.0.0.0/8"]
  }

  expect_failures = [var.service_port]
}

run "origen_abierto_rechazado" {
  command = plan

  module {
    source = "../../modules/security"
  }

  variables {
    project_name         = "pragma-notifications"
    environment          = "dev"
    service_name         = "notifications"
    vpc_id               = "vpc-0123456789abcdef0"
    service_port         = 8080
    allowed_ingress_cidrs = ["0.0.0.0/0"]
  }

  expect_failures = [aws_security_group.notifications]
}

run "instancia_privada_con_recursos_esperados" {
  command = plan

  module {
    source = "../../modules/compute"
  }

  variables {
    project_name            = "pragma-notifications"
    environment             = "dev"
    service_name            = "notifications"
    subnet_id               = "subnet-0123456789abcdef0"
    security_group_id       = "sg-0123456789abcdef0"
    ami_id                  = "ami-0123456789abcdef0"
    instance_type           = "t3.micro"
    allowed_instance_types  = ["t3.micro", "t3.small"]
    root_volume_size        = 20
  }

  assert {
    condition = (
      aws_instance.notifications.ami == "ami-0123456789abcdef0" &&
      aws_instance.notifications.instance_type == "t3.micro" &&
      aws_instance.notifications.subnet_id == "subnet-0123456789abcdef0" &&
      contains(aws_instance.notifications.vpc_security_group_ids, "sg-0123456789abcdef0")
    )
    error_message = "La instancia debe usar la AMI, el tipo, la subred y el grupo de seguridad configurados."
  }

  assert {
    condition = (
      !aws_instance.notifications.associate_public_ip_address &&
      aws_instance.notifications.monitoring
    )
    error_message = "La instancia debe permanecer privada y tener monitoreo detallado habilitado."
  }

  assert {
    condition = (
      aws_instance.notifications.tags["Project"] == "pragma-notifications" &&
      aws_instance.notifications.tags["Environment"] == "dev" &&
      aws_instance.notifications.tags["Service"] == "notifications"
    )
    error_message = "La instancia debe conservar las etiquetas comunes del servicio."
  }
}

run "instancia_endurecida" {
  command = plan

  module {
    source = "../../modules/compute"
  }

  variables {
    project_name           = "pragma-notifications"
    environment            = "dev"
    service_name           = "notifications"
    subnet_id              = "subnet-0123456789abcdef0"
    security_group_id      = "sg-0123456789abcdef0"
    ami_id                 = "ami-0123456789abcdef0"
    instance_type          = "t3.small"
    allowed_instance_types = ["t3.micro", "t3.small"]
    root_volume_size       = 32
  }

  assert {
    condition = (
      aws_instance.notifications.metadata_options[0].http_endpoint == "enabled" &&
      aws_instance.notifications.metadata_options[0].http_tokens == "required"
    )
    error_message = "La instancia debe exigir tokens IMDSv2 en el servicio de metadatos."
  }

  assert {
    condition = (
      aws_instance.notifications.root_block_device[0].encrypted &&
      aws_instance.notifications.root_block_device[0].volume_type == "gp3" &&
      aws_instance.notifications.root_block_device[0].volume_size == 32
    )
    error_message = "El volumen raíz debe ser gp3, estar cifrado y usar el tamaño configurado."
  }
}

run "tipo_de_instancia_no_permitido" {
  command = plan

  module {
    source = "../../modules/compute"
  }

  variables {
    project_name           = "pragma-notifications"
    environment            = "dev"
    service_name           = "notifications"
    subnet_id              = "subnet-0123456789abcdef0"
    security_group_id      = "sg-0123456789abcdef0"
    ami_id                 = "ami-0123456789abcdef0"
    instance_type          = "m5.large"
    allowed_instance_types = ["t3.micro", "t3.small"]
    root_volume_size       = 20
  }

  expect_failures = [aws_instance.notifications]
}

run "ami_invalida_rechazada" {
  command = plan

  module {
    source = "../../modules/compute"
  }

  variables {
    project_name           = "pragma-notifications"
    environment            = "dev"
    service_name           = "notifications"
    subnet_id              = "subnet-0123456789abcdef0"
    security_group_id      = "sg-0123456789abcdef0"
    ami_id                 = "ami-invalida"
    instance_type          = "t3.micro"
    allowed_instance_types = ["t3.micro", "t3.small"]
    root_volume_size       = 20
  }

  expect_failures = [var.ami_id]
}

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
mock_provider "aws" {}

run "alarma_de_estado_configurada" {
  command = apply

  module {
    source = "../../modules/observability"
  }

  variables {
    project_name            = "pragma-notifications"
    environment             = "dev"
    service_name            = "notifications"
    instance_id             = "i-0123456789abcdef0"
    alarm_actions           = ["arn:aws:sns:us-east-1:123456789012:notifications-alerts"]
    ok_actions              = ["arn:aws:sns:us-east-1:123456789012:notifications-recovery"]
    alarm_evaluation_periods = 2
    alarm_period_seconds     = 60
    alarm_threshold          = 1
  }

  assert {
    condition = (
      aws_cloudwatch_metric_alarm.notifications_status.namespace == "AWS/EC2" &&
      aws_cloudwatch_metric_alarm.notifications_status.metric_name == "StatusCheckFailed" &&
      aws_cloudwatch_metric_alarm.notifications_status.dimensions["InstanceId"] == "i-0123456789abcdef0"
    )
    error_message = "La alarma debe observar StatusCheckFailed en AWS/EC2 para la instancia recibida."
  }

  assert {
    condition = (
      aws_cloudwatch_metric_alarm.notifications_status.statistic == "Maximum" &&
      aws_cloudwatch_metric_alarm.notifications_status.period == 60 &&
      aws_cloudwatch_metric_alarm.notifications_status.evaluation_periods == 2 &&
      aws_cloudwatch_metric_alarm.notifications_status.threshold == 1 &&
      aws_cloudwatch_metric_alarm.notifications_status.comparison_operator == "GreaterThanOrEqualToThreshold" &&
      aws_cloudwatch_metric_alarm.notifications_status.treat_missing_data == "breaching"
    )
    error_message = "La alarma debe usar el periodo, las evaluaciones, el umbral, el operador y el tratamiento de datos faltantes configurados."
  }
}

run "acciones_de_alarma_y_recuperacion" {
  command = plan

  module {
    source = "../../modules/observability"
  }

  variables {
    project_name             = "pragma-notifications"
    environment              = "dev"
    service_name             = "notifications"
    instance_id              = "i-0123456789abcdef0"
    alarm_actions            = ["arn:aws:sns:us-east-1:123456789012:notifications-alerts"]
    ok_actions               = ["arn:aws:sns:us-east-1:123456789012:notifications-recovery"]
    alarm_evaluation_periods = 2
    alarm_period_seconds     = 60
    alarm_threshold          = 1
  }

  assert {
    condition = (
      toset(aws_cloudwatch_metric_alarm.notifications_status.alarm_actions) == toset(["arn:aws:sns:us-east-1:123456789012:notifications-alerts"]) &&
      toset(aws_cloudwatch_metric_alarm.notifications_status.ok_actions) == toset(["arn:aws:sns:us-east-1:123456789012:notifications-recovery"])
    )
    error_message = "La alarma debe asociar las acciones configuradas a los estados ALARM y OK respectivamente."
  }

  assert {
    condition = (
      aws_cloudwatch_metric_alarm.notifications_status.tags["Project"] == "pragma-notifications" &&
      aws_cloudwatch_metric_alarm.notifications_status.tags["Environment"] == "dev" &&
      aws_cloudwatch_metric_alarm.notifications_status.tags["Service"] == "notifications"
    )
    error_message = "La alarma debe conservar las etiquetas comunes."
  }
}

run "periodo_invalido_rechazado" {
  command = plan

  module {
    source = "../../modules/observability"
  }

  variables {
    project_name             = "pragma-notifications"
    environment              = "dev"
    service_name             = "notifications"
    instance_id              = "i-0123456789abcdef0"
    alarm_actions            = ["arn:aws:sns:us-east-1:123456789012:notifications-alerts"]
    ok_actions               = []
    alarm_evaluation_periods = 0
    alarm_period_seconds     = 60
    alarm_threshold          = 1
  }

  expect_failures = [var.alarm_evaluation_periods]
}

run "umbral_invalido_rechazado" {
  command = plan

  module {
    source = "../../modules/observability"
  }

  variables {
    project_name             = "pragma-notifications"
    environment              = "dev"
    service_name             = "notifications"
    instance_id              = "i-0123456789abcdef0"
    alarm_actions            = ["arn:aws:sns:us-east-1:123456789012:notifications-alerts"]
    ok_actions               = []
    alarm_evaluation_periods = 2
    alarm_period_seconds     = 60
    alarm_threshold          = 2
  }

  expect_failures = [aws_cloudwatch_metric_alarm.notifications_status]
}

// === ARCHIVO: modules/subnets/variables.tf ===
variable "vpc_id" {
  description = "Identificador de la VPC donde se crean las subredes del servicio. Debe corresponder a una VPC ya aprovisionada por el modulo de red."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0
    error_message = "vpc_id debe identificar una VPC existente y no puede estar vacio."
  }
}

variable "subnet_cidrs" {
  description = "Bloques CIDR IPv4 de las subredes. El orden se corresponde con availability_zones: cada posicion representa un par CIDR-zona."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.subnet_cidrs) > 0
    error_message = "subnet_cidrs debe contener al menos un bloque CIDR para poder crear una subred."
  }

  validation {
    condition = alltrue([
      for cidr in var.subnet_cidrs :
      can(regex("^([0-9]{1,3}[.]){3}[0-9]{1,3}/(1[6-9]|2[0-8])$", cidr)) &&
      can(cidrhost(cidr, 0))
    ])
    error_message = "Cada elemento de subnet_cidrs debe ser un CIDR IPv4 valido con prefijo entre /16 y /28, apto para una subred de VPC."
  }
}

variable "availability_zones" {
  description = "Zonas utilizables para las subredes. Cada objeto conserva el id estable de la zona y su nombre visible para mantener correspondencia CIDR-zona."
  type = list(object({
    id   = string
    name = string
  }))
  nullable = false

  validation {
    condition     = length(var.availability_zones) > 0
    error_message = "availability_zones debe contener al menos una zona utilizable descubierta para la cuenta."
  }

  validation {
    condition = alltrue([
      for zone in var.availability_zones :
      try(
        length(trimspace(zone.id)) > 0 &&
        length(trimspace(zone.name)) > 0,
        false
      )
    ])
    error_message = "Cada zona debe ser un objeto completo con los atributos id y name informados; no se admiten valores nulos ni cadenas vacias."
  }

  validation {
    condition = (
      length(distinct([for zone in var.availability_zones : zone.id])) == length(var.availability_zones) &&
      length(distinct([for zone in var.availability_zones : zone.name])) == length(var.availability_zones)
    )
    error_message = "availability_zones no puede repetir identificadores ni nombres de zona: cada subred necesita una clave estable y unica."
  }
}

variable "project_name" {
  description = "Proyecto propietario de las subredes. Forma parte de las etiquetas comunes y del prefijo de nombres."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno al que pertenecen las subredes y que se publica en sus etiquetas."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio de negocio asociado a las subredes. Se utiliza en las etiquetas comunes y en la nomenclatura."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras, numeros o guiones."
  }
}

variable "additional_tags" {
  description = "Etiquetas adicionales de costo o propiedad. Las etiquetas obligatorias de gobierno se aplican despues y no pueden ser reemplazadas."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = length(setintersection(keys(var.additional_tags), ["Project", "Environment", "Service", "ManagedBy"])) == 0
    error_message = "additional_tags no puede redefinir las etiquetas obligatorias Project, Environment, Service o ManagedBy."
  }
}

// === ARCHIVO: modules/subnets/locals.tf ===
locals {
  name_prefix        = "${var.project_name}-${var.environment}-${var.service_name}"
  subnet_name_prefix = "${local.name_prefix}-subnet"

  governance_tags = {
    Project     = var.project_name
    Environment = var.environment
    Service     = var.service_name
    ManagedBy   = "Terraform"
  }

  # Las etiquetas del llamador se incorporan primero. El segundo mapa prevalece
  # para que Project, Environment, Service y ManagedBy sean siempre consistentes.
  common_tags = merge(
    var.additional_tags,
    local.governance_tags
  )
}

// === ARCHIVO: modules/subnets/outputs.tf ===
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

// === ARCHIVO: modules/security/variables.tf ===
variable "project_name" {
  description = "Proyecto propietario del grupo de seguridad. Se utiliza en las etiquetas comunes y en el prefijo de nombres."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno al que pertenece el grupo de seguridad."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio protegido por el grupo de seguridad. Se incorpora a las etiquetas y al nombre del recurso."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras minusculas, numeros o guiones."
  }
}

variable "vpc_id" {
  description = "Identificador de la VPC donde se crea el grupo de seguridad. Todas sus reglas quedan limitadas a ese dominio de red."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "vpc_id debe ser un identificador AWS valido con formato vpc- seguido de 8 o 17 caracteres hexadecimales."
  }
}

variable "service_port" {
  description = "Puerto TCP en el que escucha el servicio de notificaciones. Es el unico puerto expuesto a los origenes de ingreso autorizados."
  type        = number
  nullable    = false

  validation {
    condition = (
      floor(var.service_port) == var.service_port &&
      var.service_port >= 1 &&
      var.service_port <= 65535
    )
    error_message = "service_port debe ser un numero entero comprendido entre 1 y 65535."
  }
}

variable "allowed_ingress_cidrs" {
  description = "Bloques CIDR IPv4 desde los que se permite alcanzar el puerto del servicio. Deben ser origenes explicitos y nunca una apertura al mundo."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.allowed_ingress_cidrs) > 0
    error_message = "allowed_ingress_cidrs debe contener al menos un origen autorizado; un servicio sin consumidores declarados no debe aprovisionarse."
  }

  validation {
    condition = alltrue([
      for cidr in var.allowed_ingress_cidrs :
      can(cidrnetmask(cidr))
    ])
    error_message = "Cada elemento de allowed_ingress_cidrs debe ser un bloque CIDR IPv4 valido, por ejemplo 10.20.0.0/16."
  }

  validation {
    condition = alltrue([
      for cidr in var.allowed_ingress_cidrs :
      !contains(["0.0.0.0/0", "::/0"], cidr)
    ])
    error_message = "El servicio no puede exponerse a Internet: 0.0.0.0/0 y ::/0 no son origenes de ingreso permitidos."
  }

  validation {
    condition     = length(var.allowed_ingress_cidrs) == length(distinct(var.allowed_ingress_cidrs))
    error_message = "allowed_ingress_cidrs no debe contener bloques repetidos; cada origen se declara una sola vez."
  }
}

variable "egress_rules" {
  description = "Reglas de salida tipadas. Cada regla declara protocolo, rango de puertos, destinos CIDR y una justificacion operativa."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  nullable = false

  default = [
    {
      description = "Salida HTTPS para APIs externas y servicios de notificacion"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  validation {
    condition     = length(var.egress_rules) > 0
    error_message = "egress_rules debe declarar al menos una salida necesaria para la operacion del servicio."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      length(trimspace(rule.description)) >= 10
    ])
    error_message = "Cada regla de salida debe incluir una descripcion de al menos 10 caracteres que justifique su apertura."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      floor(rule.from_port) == rule.from_port &&
      floor(rule.to_port) == rule.to_port &&
      rule.from_port >= 1 &&
      rule.from_port <= 65535 &&
      rule.to_port >= rule.from_port &&
      rule.to_port <= 65535
    ])
    error_message = "Los puertos de salida deben ser enteros entre 1 y 65535, y to_port debe ser mayor o igual que from_port."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      contains(["tcp", "udp"], lower(rule.protocol))
    ])
    error_message = "El protocolo de cada regla de salida debe ser tcp o udp; no se permite all ni protocolos sin control de puertos."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      length(rule.cidr_blocks) > 0 &&
      length(rule.cidr_blocks) == length(distinct(rule.cidr_blocks)) &&
      alltrue([
        for cidr in rule.cidr_blocks :
        can(cidrnetmask(cidr))
      ])
    ])
    error_message = "Cada regla de salida necesita destinos CIDR IPv4 validos y no repetidos."
  }
}

variable "additional_tags" {
  description = "Etiquetas complementarias de costo o propiedad. Las etiquetas obligatorias se aplican despues y no pueden ser reemplazadas."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = length(setintersection(
      keys(var.additional_tags),
      ["Project", "Environment", "Service", "ManagedBy"]
    )) == 0
    error_message = "additional_tags no puede redefinir las etiquetas obligatorias Project, Environment, Service o ManagedBy."
  }
}

// === ARCHIVO: modules/security/locals.tf ===
locals {
  name_prefix         = "${var.project_name}-${var.environment}-${var.service_name}"
  security_group_name = "${local.name_prefix}-sg"

  common_tags = merge(
    var.additional_tags,
    {
      Project     = var.project_name
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
    }
  )

  security_group_tags = merge(
    local.common_tags,
    {
      Name      = local.security_group_name
      Component = "security"
    }
  )
}

// === ARCHIVO: modules/security/outputs.tf ===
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

// === ARCHIVO: modules/compute/variables.tf ===
# Entradas del módulo de cómputo. Las validaciones detienen el aprovisionamiento
# antes de crear recursos cuando una AMI, un tipo de instancia o un volumen no
# cumple el contrato de seguridad y capacidad definido para el servicio.

variable "project_name" {
  description = "Proyecto propietario de la instancia. Forma parte del prefijo de nombres y de las etiquetas obligatorias."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minúscula, contener solo letras, números o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno en el que se despliega el cómputo."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio ejecutado por la instancia y utilizado en nombres y etiquetas."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minúscula y contener únicamente letras minúsculas, números o guiones."
  }
}

variable "ami_id" {
  description = "AMI del sistema operativo. Se admiten identificadores AWS con 8 o 17 caracteres hexadecimales después del prefijo ami-."
  type        = string
  default     = "ami-0c02fb55956c7d316"
  nullable    = false

  validation {
    condition     = can(regex("^ami-[0-9a-f]{8}([0-9a-f]{9})?$", var.ami_id))
    error_message = "ami_id debe tener el formato ami- seguido de exactamente 8 o 17 caracteres hexadecimales en minúscula."
  }
}

variable "instance_type" {
  description = "Tipo de instancia solicitado para el servicio de notificaciones."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe usar el formato familia.tamaño de AWS, por ejemplo t3.micro o m6i.large."
  }
}

variable "allowed_instance_types" {
  description = "Lista permitida que limita el cómputo a familias y tamaños aprobados para el entorno."
  type        = list(string)
  default     = ["t3.micro", "t3.small", "t3.medium"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_instance_types) > 0 &&
      length(var.allowed_instance_types) == length(distinct(var.allowed_instance_types)) &&
      alltrue([
        for instance_type in var.allowed_instance_types :
        can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", instance_type))
      ])
    )
    error_message = "allowed_instance_types debe ser una lista no vacía, sin duplicados y con tipos de instancia AWS válidos."
  }
}

variable "subnet_id" {
  description = "Subred privada en la que se ubicará la instancia. Debe pertenecer a una de las zonas de la red del servicio."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^subnet-[0-9a-f]{8}([0-9a-f]{9})?$", var.subnet_id))
    error_message = "subnet_id debe ser un identificador de subred AWS válido."
  }
}

variable "security_group_ids" {
  description = "Grupos de seguridad que aplican las reglas de entrada y salida de mínimo privilegio a la instancia."
  type        = list(string)
  nullable    = false

  validation {
    condition = (
      length(var.security_group_ids) > 0 &&
      length(var.security_group_ids) == length(distinct(var.security_group_ids)) &&
      alltrue([
        for security_group_id in var.security_group_ids :
        can(regex("^sg-[0-9a-f]{8}([0-9a-f]{9})?$", security_group_id))
      ])
    )
    error_message = "security_group_ids debe contener al menos un identificador sg- válido y no puede tener duplicados."
  }
}

variable "root_volume_size_gb" {
  description = "Capacidad del volumen raíz en GiB. El rango evita discos insuficientes para el sistema y crecimientos accidentales."
  type        = number
  default     = 20
  nullable    = false

  validation {
    condition = (
      var.root_volume_size_gb >= 8 &&
      var.root_volume_size_gb <= 1024 &&
      floor(var.root_volume_size_gb) == var.root_volume_size_gb
    )
    error_message = "root_volume_size_gb debe ser un entero entre 8 y 1024 GiB."
  }
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS para el disco raíz. Se limita a opciones de propósito general disponibles para el servicio."
  type        = string
  default     = "gp3"
  nullable    = false

  validation {
    condition     = contains(["gp2", "gp3"], var.root_volume_type)
    error_message = "root_volume_type debe ser gp2 o gp3."
  }
}

variable "enable_detailed_monitoring" {
  description = "Habilita el monitoreo detallado de CloudWatch para observar el comportamiento de la instancia con mayor resolución."
  type        = bool
  default     = true
  nullable    = false
}

variable "additional_tags" {
  description = "Etiquetas adicionales de costo o propiedad. No pueden reemplazar las etiquetas obligatorias del módulo."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = (
      length(setintersection(
        keys(var.additional_tags),
        ["Project", "Environment", "Service", "ManagedBy", "Name", "Component"]
      )) == 0 &&
      alltrue([
        for key, value in var.additional_tags :
        length(trimspace(key)) > 0 && length(trimspace(key)) <= 128 &&
        length(value) <= 256
      ])
    )
    error_message = "additional_tags no puede redefinir etiquetas reservadas y debe respetar las longitudes máximas de AWS."
  }
}

// === ARCHIVO: modules/compute/locals.tf ===
# Las etiquetas se centralizan para que instancia y volúmenes compartan la misma
# trazabilidad. additional_tags se combina primero: las claves obligatorias
# siempre prevalecen y no pueden ser sustituidas por valores del entorno.

locals {
  name_prefix = "${var.project_name}-${var.environment}-${var.service_name}"

  common_tags = merge(
    var.additional_tags,
    {
      Project     = var.project_name
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
      Component   = "compute"
    }
  )

  instance_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-instance"
      Role = "notification-service"
    }
  )

  root_volume_tags = merge(
    local.common_tags,
    {
      Name       = "${local.name_prefix}-root-volume"
      VolumeRole = "root"
      Encrypted  = "true"
    }
  )

  # Alias estable para los recursos que etiquetan todos los volúmenes EBS con
  # el mismo contrato. Mantiene separada la intención del nombre del volumen.
  volume_tags = local.root_volume_tags
}

// === ARCHIVO: modules/compute/outputs.tf ===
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

// === ARCHIVO: modules/observability/variables.tf ===
// Entradas del modulo de observabilidad: identifican la instancia vigilada y
// gobiernan la alarma de comprobacion de estado sin acoplar el modulo a la
// implementacion interna de computo.

variable "project_name" {
  description = "Proyecto al que pertenece la alarma. Se usa en el prefijo de nombres y en la etiqueta comun Project."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,24}$", var.project_name))
    error_message = "project_name debe iniciar con letra minuscula, contener solo letras, numeros o guiones y tener entre 3 y 25 caracteres."
  }
}

variable "environment" {
  description = "Entorno observado por la alarma. Limita los valores admitidos para evitar alarmas huerfanas en entornos no soportados."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Servicio cuya instancia se vigila. Se refleja en el nombre y en las etiquetas comunes de la alarma."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.service_name))
    error_message = "service_name debe iniciar con letra minuscula y contener solo letras, numeros o guiones."
  }
}

variable "instance_id" {
  description = "Identificador de la instancia EC2 recibida desde el modulo de computo. Es la dimension InstanceId de la alarma; no se acepta una IP ni un ARN en su lugar."
  type        = string
  nullable    = false
}

variable "alarm_evaluation_periods" {
  description = "Numero de periodos consecutivos que deben incumplir la metrica antes de disparar la alarma."
  type        = number
  default     = 2

  validation {
    condition     = var.alarm_evaluation_periods >= 1 && var.alarm_evaluation_periods <= 10 && floor(var.alarm_evaluation_periods) == var.alarm_evaluation_periods
    error_message = "alarm_evaluation_periods debe ser un entero entre 1 y 10: fuera de ese rango la alarma es demasiado sensible o demasiado lenta."
  }
}

variable "alarm_period_seconds" {
  description = "Duracion de cada periodo de evaluacion en segundos. CloudWatch exige granularidad de 60 segundos para las metricas estandar de EC2."
  type        = number
  default     = 300

  validation {
    condition     = var.alarm_period_seconds >= 60 && var.alarm_period_seconds % 60 == 0
    error_message = "alarm_period_seconds debe ser de 60 segundos o un multiplo de 60 mayor o igual que 60."
  }
}

variable "alarm_status_check_failed_threshold" {
  description = "Umbral de la metrica StatusCheckFailed. La metrica solo publica 0 o 1, por lo que cualquier valor distinto de 1 deja la alarma inutilizable."
  type        = number
  default     = 1

  validation {
    condition     = var.alarm_status_check_failed_threshold == 1
    error_message = "alarm_status_check_failed_threshold debe ser exactamente 1: StatusCheckFailed es binaria y un umbral distinto nunca se dispara o se dispara siempre."
  }
}

variable "alarm_treat_missing_data" {
  description = "Tratamiento de los periodos sin datos. missing conserva el comportamiento nativo de CloudWatch; breaching fuerza el disparo ante ausencia de muestras."
  type        = string
  default     = "missing"
  nullable    = false

  validation {
    condition     = contains(["missing", "notBreaching", "breaching", "ignore"], var.alarm_treat_missing_data)
    error_message = "alarm_treat_missing_data debe ser uno de: missing, notBreaching, breaching o ignore."
  }
}

variable "alarm_actions" {
  description = "Acciones ejecutadas cuando la alarma entra en estado ALARM. Si se suministran, cada elemento debe ser un ARN valido de SNS, Lambda, Systems Manager o Auto Scaling."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for action_arn in var.alarm_actions :
      can(regex("^arn:aws[a-zA-Z-]*:[a-z0-9-]+:[a-z0-9-]*:[0-9]{12}:.+$", action_arn))
    ])
    error_message = "Cada elemento de alarm_actions debe ser un ARN de AWS bien formado, por ejemplo arn:aws:sns:us-east-1:123456789012:notificaciones."
  }
}

variable "ok_actions" {
  description = "Acciones ejecutadas cuando la alarma vuelve a estado OK, usadas para la recuperacion automatica o el cierre de incidentes."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for action_arn in var.ok_actions :
      can(regex("^arn:aws[a-zA-Z-]*:[a-z0-9-]+:[a-z0-9-]*:[0-9]{12}:.+$", action_arn))
    ])
    error_message = "Cada elemento de ok_actions debe ser un ARN de AWS bien formado y pertenecer a la misma cuenta y particion del despliegue."
  }
}

variable "insufficient_data_actions" {
  description = "Acciones ejecutadas cuando la alarma queda en INSUFFICIENT_DATA. Se valida su formato aunque la lista sea opcional."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for action_arn in var.insufficient_data_actions :
      can(regex("^arn:aws[a-zA-Z-]*:[a-z0-9-]+:[a-z0-9-]*:[0-9]{12}:.+$", action_arn))
    ])
    error_message = "Cada elemento de insufficient_data_actions debe ser un ARN de AWS valido; no se aceptan nombres sueltos ni ARN incompletos."
  }
}

variable "alarm_cpu_threshold" {
  description = "Referencia porcentual de CPU para los tableros o alarmas complementarias del servicio. No altera la alarma binaria de comprobacion de estado."
  type        = number
  default     = 80

  validation {
    condition     = var.alarm_cpu_threshold > 0 && var.alarm_cpu_threshold <= 100
    error_message = "alarm_cpu_threshold debe ser un porcentaje mayor que 0 y menor o igual que 100."
  }
}

variable "enable_detailed_monitoring" {
  description = "Indica si el computo publica metricas con granularidad de un minuto. Se conserva como entrada para mantener coherencia con el modulo de computo."
  type        = bool
  default     = true
}

variable "additional_tags" {
  description = "Etiquetas complementarias de costo o propiedad. Las etiquetas obligatorias se fusionan despues para que no puedan ser reemplazadas."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = length(setintersection(keys(var.additional_tags), ["Project", "Environment", "Service", "ManagedBy"])) == 0
    error_message = "additional_tags no puede redefinir las etiquetas obligatorias Project, Environment, Service o ManagedBy."
  }
}

// === ARCHIVO: modules/observability/locals.tf ===
// Etiquetado comun del modulo de observabilidad. Centraliza la convencion
// proyecto-entorno-servicio para que la alarma sea identificable en consola,
// reportes de costo y politicas de gobierno.

locals {
  name_prefix = "${var.project_name}-${var.environment}-${var.service_name}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Service     = var.service_name
    ManagedBy   = "terraform"
  }

  // Las etiquetas del llamador se colocan primero: las obligatorias siempre
  // prevalecen y ningun entorno puede alterar la propiedad del recurso.
  merged_tags = merge(var.additional_tags, local.common_tags)

  alarm_name = "${local.name_prefix}-status-check-failed"

  alarm_description = "Falla de comprobacion de estado de la instancia ${var.instance_id} del servicio ${var.service_name} en ${var.environment}. Revisa el estado de la instancia EC2, su red y el volumen raiz antes de escalar el incidente."
}

// === ARCHIVO: modules/observability/outputs.tf ===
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

// === ARCHIVO: environments/dev/terraform.tfvars ===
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

// === ARCHIVO: environments/prod/terraform.tfvars ===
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

// === ARCHIVO: modules/discovery/outputs.tf ===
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

// === ARCHIVO: modules/network/outputs.tf ===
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

// === ARCHIVO: main.tf ===
# Composicion del modulo raiz. Cada capacidad vive en su propio modulo y aqui solo
# se conectan las salidas de una etapa con las entradas de la siguiente:
# descubrimiento de zonas -> red -> subredes -> seguridad -> computo -> observabilidad.

module "discovery" {
  source = "./modules/discovery"

  expected_region        = var.aws_region
  min_availability_zones = var.min_availability_zones
}

module "network" {
  source = "./modules/network"

  project_name         = var.project_name
  environment          = var.environment
  service_name         = var.service_name
  vpc_cidr             = var.vpc_cidr
  enable_dns_support   = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames
  additional_tags      = var.additional_tags
}

module "subnets" {
  source = "./modules/subnets"

  vpc_id       = module.network.vpc_id
  subnet_cidrs = var.private_subnet_cidrs
  availability_zones = [
    for name, id in module.discovery.availability_zone_ids_by_name : {
      id   = id
      name = name
    }
  ]
  project_name    = var.project_name
  environment     = var.environment
  service_name    = var.service_name
  additional_tags = var.additional_tags
}

module "security" {
  source = "./modules/security"

  project_name          = var.project_name
  environment           = var.environment
  service_name          = var.service_name
  vpc_id                = module.network.vpc_id
  service_port          = var.service_port
  allowed_ingress_cidrs = var.allowed_ingress_cidrs
  additional_tags       = var.additional_tags
}

module "compute" {
  source = "./modules/compute"

  project_name               = var.project_name
  environment                = var.environment
  service_name               = var.service_name
  instance_type              = var.instance_type
  allowed_instance_types     = var.allowed_instance_types
  subnet_id                  = module.subnets.subnet_ids[0]
  security_group_ids         = [module.security.security_group_id]
  root_volume_size_gb        = var.root_volume_size_gb
  enable_detailed_monitoring = var.enable_detailed_monitoring
  additional_tags            = var.additional_tags
}

module "observability" {
  source = "./modules/observability"

  project_name                        = var.project_name
  environment                         = var.environment
  service_name                        = var.service_name
  instance_id                         = module.compute.instance_id
  alarm_evaluation_periods            = var.alarm_evaluation_periods
  alarm_period_seconds                = var.alarm_period_seconds
  alarm_status_check_failed_threshold = var.alarm_status_check_failed_threshold
  alarm_treat_missing_data            = var.alarm_treat_missing_data
  alarm_cpu_threshold                 = var.alarm_cpu_threshold
  enable_detailed_monitoring          = var.enable_detailed_monitoring
  additional_tags                     = var.additional_tags
}

# Verificacion de capacidad multizona: la raiz no crea las subredes, pero comprueba
# que el conjunto compuesto cubre el minimo de zonas solicitado y que cada CIDR
# configurado termino asociado a una subred en una zona distinta.
check "multizone_subnet_capacity" {
  assert {
    condition     = length(module.discovery.availability_zone_names) >= var.min_availability_zones
    error_message = "El descubrimiento entrego menos zonas utilizables que min_availability_zones: no hay capacidad para una red multizona."
  }

  assert {
    condition     = length(var.private_subnet_cidrs) <= length(module.discovery.availability_zone_names)
    error_message = "Hay mas CIDR privados configurados que zonas utilizables: cada subred requiere una zona de disponibilidad distinta."
  }

  assert {
    condition     = length(module.subnets.subnet_ids) == length(var.private_subnet_cidrs)
    error_message = "La cantidad de subredes aprovisionadas no coincide con la cantidad de CIDR privados configurados."
  }

  assert {
    condition     = length(module.subnets.subnet_ids) >= var.min_availability_zones
    error_message = "La red compuesta no alcanza el minimo de zonas de disponibilidad solicitado para el servicio."
  }
}

// === ARCHIVO: outputs.tf ===
# Salidas operativas del aprovisionamiento. Se exponen unicamente datos no sensibles
# que permiten verificar el despliegue y encadenar otros componentes del stack.

output "availability_zone_names" {
  description = "Nombres de las zonas de disponibilidad utilizables descubiertas para el servicio."
  value       = module.discovery.availability_zone_names
}

output "availability_zone_ids" {
  description = "Identificadores de zona asociados a los nombres descubiertos, utiles para correlacionar capacidad entre cuentas."
  value       = module.discovery.availability_zone_ids
}

output "vpc_id" {
  description = "Identificador de la VPC donde se aprovisiona el servicio de notificaciones."
  value       = module.network.vpc_id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR principal asociado a la VPC del servicio."
  value       = module.network.vpc_cidr_block
}

output "subnet_ids" {
  description = "Identificadores de las subredes privadas creadas, uno por cada par CIDR-zona compuesto."
  value       = module.subnets.subnet_ids
}

output "subnet_ids_by_zone_name" {
  description = "Mapa de identificadores de subred indexado por nombre de zona, para ubicar capacidad por zona."
  value       = module.subnets.subnet_ids_by_zone_name
}

output "security_group_id" {
  description = "Identificador del grupo de seguridad que restringe el trafico de la instancia del servicio."
  value       = module.security.security_group_id
}

output "security_group_name" {
  description = "Nombre asignado al grupo de seguridad del servicio."
  value       = module.security.security_group_name
}

output "instance_id" {
  description = "Identificador de la instancia de computo aprovisionada para el servicio."
  value       = module.compute.instance_id
}

output "instance_private_ip" {
  description = "Direccion IP privada de la instancia; el servicio no recibe direccion publica."
  value       = module.compute.private_ip
}

output "instance_availability_zone" {
  description = "Zona de disponibilidad donde quedo ubicada la instancia del servicio."
  value       = module.compute.availability_zone
}

output "status_alarm_arn" {
  description = "ARN de la alarma de comprobacion de estado asociada a la instancia."
  value       = module.observability.status_alarm_arn
}

output "status_alarm_name" {
  description = "Nombre de la alarma de comprobacion de estado del servicio."
  value       = module.observability.status_alarm_name
}
```
