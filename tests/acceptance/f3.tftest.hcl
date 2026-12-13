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