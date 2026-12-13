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