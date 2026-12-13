# Aprovisionamiento de Infraestructura con Terraform

El objetivo es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform. El servicio de notificaciones se ejecuta en AWS y requiere una red configurada y recursos de computo aprovisionados. La infraestructura debe ser versionada y gestionada como código.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** Terraform con el proveedor hashicorp/aws
- **Version:** Terraform 1.9.8; AWS Provider 5.x

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.9.8+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/discovery init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/observability init -backend=false && terraform -chdir=modules/security init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/discovery validate && terraform -chdir=modules/network validate && terraform -chdir=modules/observability validate && terraform -chdir=modules/security validate && terraform -chdir=modules/subnets validate` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/discovery init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/observability init -backend=false && terraform -chdir=modules/security init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/discovery validate && terraform -chdir=modules/network validate && terraform -chdir=modules/observability validate && terraform -chdir=modules/security validate && terraform -chdir=modules/subnets validate`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración Inicial

**Objetivo:** Configurar el entorno de Terraform y definir la estructura básica del proyecto.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Configurar el entorno de Terraform.
- Definir la estructura básica del proyecto de Terraform.
- Identificar los recursos de AWS necesarios para el servicio de notificaciones.

**Entregable:** Proyecto de Terraform configurado con estructura básica y recursos identificados.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de Terraform para gestionar infraestructura como código.
- Configuración de proveedores en Terraform.

</details>

### Fase 2: Definición de la Infraestructura

**Objetivo:** Definir la red y el computo necesarios para el servicio de notificaciones en Terraform.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Definir la red virtual (VPC) en Terraform.
- Configurar subredes y grupos de seguridad.
- Definir los recursos de computo (instancias EC2) en Terraform.

**Entregable:** Definición de la red y el computo en Terraform.

<details>
<summary>Pistas de conocimiento</summary>

- Creación de VPC y subredes en AWS.
- Configuración de grupos de seguridad en AWS.
- Aprovisionamiento de instancias EC2 en AWS.

</details>

### Fase 3: Aprovisionamiento y Verificación

**Objetivo:** Aprovisionar la infraestructura definida y verificar su correcto funcionamiento.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Reancla la fase a aws_cloudwatch_metric_alarm.notifications_status: la verificación debe comprobar su asociación con la instancia y ejecutar sus casos de aceptación.
- Ejecuta terraform validate, un plan y un apply de prueba con el proveedor AWS simulado; no solicites credenciales reales ni aprovisiones recursos facturables.
- Documenta comandos, entradas no sensibles y resultados junto al código, conserva el bloqueo de versiones de Terraform y demuestra que un segundo plan no propone cambios.

**Entregable:** Infraestructura de red, cómputo y verificación aprovisionada mediante un apply de prueba reproducible, con evidencia versionada del proceso.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de comandos de Terraform para aprovisionar la infraestructura.
- Verificación del funcionamiento de la infraestructura en AWS.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y para qué se utiliza en este contexto?
- **paraQueSirve**: ¿Para qué sirve versionar la infraestructura del servicio de notificaciones?
- **comoSeUsa**: ¿Cómo se usa Terraform para aprovisionar la red y el computo en AWS?

## Criterios de Evaluacion

- Configuración inicial del entorno de Terraform.
- Definición de la red y el computo en Terraform.
- Aprovisionamiento y verificación de la infraestructura.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial | Descubrimiento y validación de capacidad multizona | `modules/discovery/availability_zones.tf:data.aws_availability_zones.available` | El proyecto declara versiones de Terraform y del proveedor AWS, organiza la configuración por recurso y no contiene credenciales embebidas.; Con respuestas controladas del proveedor simulado, la lectura de zonas expone al menos dos zonas utilizables para la red.; Si no existen suficientes zonas utilizables, la validación falla con un diagnóstico explícito y no devuelve una lista vacía como resultado exitoso.; La configuración supera la validación de Terraform y las pruebas de p1 se ejecutan sin credenciales ni acceso a AWS. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Definición de la Infraestructura | Definición de red base y validación de CIDR | `modules/network/vpc.tf:aws_vpc.notifications` | Con entradas válidas, el plan declara una VPC, subredes distribuidas en al menos dos zonas, un grupo de seguridad y una instancia asociada.; La instancia no recibe IP pública, exige IMDSv2 y mantiene cifrado su volumen raíz.; Los CIDR, las reglas de red y los parámetros de cómputo inválidos detienen la validación o el plan con errores comprensibles.; Después de un apply de prueba con la misma configuración, un segundo plan no propone cambios. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la Infraestructura | Diseño de subredes multizona con direccionamiento estable | `modules/subnets/subnets.tf:aws_subnet.notifications` | Con entradas válidas, el plan declara una VPC, subredes distribuidas en al menos dos zonas, un grupo de seguridad y una instancia asociada.; La instancia no recibe IP pública, exige IMDSv2 y mantiene cifrado su volumen raíz.; Los CIDR, las reglas de red y los parámetros de cómputo inválidos detienen la validación o el plan con errores comprensibles.; Después de un apply de prueba con la misma configuración, un segundo plan no propone cambios. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la Infraestructura | Segmentación de red y aplicación de mínimo privilegio | `modules/security/security_group.tf:aws_security_group.notifications` | Con entradas válidas, el plan declara una VPC, subredes distribuidas en al menos dos zonas, un grupo de seguridad y una instancia asociada.; La instancia no recibe IP pública, exige IMDSv2 y mantiene cifrado su volumen raíz.; Los CIDR, las reglas de red y los parámetros de cómputo inválidos detienen la validación o el plan con errores comprensibles.; Después de un apply de prueba con la misma configuración, un segundo plan no propone cambios. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la Infraestructura | Aprovisionamiento de cómputo privado y endurecido | `modules/compute/instance.tf:aws_instance.notifications` | Con entradas válidas, el plan declara una VPC, subredes distribuidas en al menos dos zonas, un grupo de seguridad y una instancia asociada.; La instancia no recibe IP pública, exige IMDSv2 y mantiene cifrado su volumen raíz.; Los CIDR, las reglas de red y los parámetros de cómputo inválidos detienen la validación o el plan con errores comprensibles.; Después de un apply de prueba con la misma configuración, un segundo plan no propone cambios. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento y Verificación | Verificación observable y validación de alarmas | `modules/observability/status_alarm.tf:aws_cloudwatch_metric_alarm.notifications_status` | Un apply de prueba con el proveedor AWS simulado aprovisiona todos los recursos y un segundo plan con las mismas entradas no muestra cambios.; La alarma queda asociada a la instancia mediante su identificador y supervisa los fallos de comprobación de estado.; Los periodos, umbrales o acciones inválidos impiden obtener un plan exitoso y producen diagnósticos explícitos.; La evidencia de validación, plan, apply de prueba y verificación queda documentada sin secretos, junto con la configuración y el bloqueo de versiones. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/discovery init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/observability init -backend=false && terraform -chdir=modules/security init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/discovery validate && terraform -chdir=modules/network validate && terraform -chdir=modules/observability validate && terraform -chdir=modules/security validate && terraform -chdir=modules/subnets validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*