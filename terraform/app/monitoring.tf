locals {
  region            = "us-east-1"
  monitoring_prefix = local.prefix
  alarm_actions     = var.enable_alerts ? [aws_sns_topic.alerts[0].arn] : []

  alb_arn_suffix          = aws_lb.app.arn_suffix
  target_group_arn_suffix = aws_lb_target_group.app.arn_suffix
  ecs_cluster_name        = aws_ecs_cluster.app.name
  ecs_service_name        = aws_ecs_service.app.name

  alarms = {
    unhealthy_hosts = {
      metric = "UnHealthyHostCount", ns = "AWS/ApplicationELB", stat = "Maximum", threshold = 0
      dims   = { LoadBalancer = local.alb_arn_suffix, TargetGroup = local.target_group_arn_suffix }
    }
    alb_5xx = {
      metric = "HTTPCode_ELB_5XX_Count", ns = "AWS/ApplicationELB", stat = "Sum", threshold = 5
      dims   = { LoadBalancer = local.alb_arn_suffix }
    }
  }
}

variable "enable_alerts" {
  type    = bool
  default = false
}

variable "alert_email" {
  type    = string
  default = ""
}

resource "aws_sns_topic" "alerts" {
  count = var.enable_alerts ? 1 : 0
  name  = "${local.monitoring_prefix}-alerts"
}

resource "aws_sns_topic_subscription" "email" {
  count     = var.enable_alerts && var.alert_email != "" ? 1 : 0
  topic_arn = aws_sns_topic.alerts[0].arn
  protocol  = "email"
  endpoint  = var.alert_email
}

resource "aws_cloudwatch_metric_alarm" "this" {
  for_each            = local.alarms
  alarm_name          = "${local.monitoring_prefix}-${replace(each.key, "_", "-")}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = each.value.metric
  namespace           = each.value.ns
  period              = 60
  statistic           = each.value.stat
  threshold           = each.value.threshold
  treat_missing_data  = "notBreaching"
  dimensions          = each.value.dims
  alarm_actions       = local.alarm_actions
}

resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "${local.monitoring_prefix}-dashboard"
  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric", x = 0, y = 0, width = 12, height = 6,
        properties = {
          region = local.region, title = "ALB Health & 5XX", period = 60, stat = "Sum",
          metrics = [
            ["AWS/ApplicationELB", "HealthyHostCount", "TargetGroup", local.target_group_arn_suffix, "LoadBalancer", local.alb_arn_suffix],
            ["AWS/ApplicationELB", "UnHealthyHostCount", "TargetGroup", local.target_group_arn_suffix, "LoadBalancer", local.alb_arn_suffix],
            ["AWS/ApplicationELB", "HTTPCode_ELB_5XX_Count", "LoadBalancer", local.alb_arn_suffix]
          ]
        }
      },
      {
        type = "metric", x = 12, y = 0, width = 12, height = 6,
        properties = {
          region = local.region, title = "ECS CPU & Memory (%)", period = 60, stat = "Average",
          metrics = [
            ["AWS/ECS", "CPUUtilization", "ClusterName", local.ecs_cluster_name, "ServiceName", local.ecs_service_name],
            ["AWS/ECS", "MemoryUtilization", "ClusterName", local.ecs_cluster_name, "ServiceName", local.ecs_service_name]
          ]
        }
      }
    ]
  })
}
