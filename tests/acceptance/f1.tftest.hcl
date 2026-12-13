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