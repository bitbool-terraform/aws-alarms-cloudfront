resource "aws_cloudwatch_metric_alarm" "percent" {
  for_each =  toset(var.create_percentage_alarms)

  alarm_name        = format("%s-%s-percent",var.prefix,each.key)
  alarm_description = format("cloudfront %s percent for %s",each.key,var.description)

  comparison_operator       = var.metrics[each.key].comparison_operator
  evaluation_periods        = try(var.evaluation_periods[each.key],var.default_evaluation_periods)
  threshold                 = try(var.threshold_percentage[each.key],var.threshold_percentage)


  metric_name = var.metrics[each.key].metric_name
  namespace   = var.metrics[each.key].namespace
  period      = try(var.period[each.key],var.default_period)
  statistic   = var.metrics[each.key].stat
  unit        = try(var.metrics[each.key].unit,null)
  
  dimensions = {
    Region         = var.cloudfront_region
    DistributionId = split("/",var.cloudfront_distribution_arn)[1] 
  }

  alarm_actions             = coalesce(var.alarm_actions,var.actions)
  ok_actions                = coalesce(var.ok_actions,var.actions)
  insufficient_data_actions = coalesce(var.insufficient_data_actions,var.actions)

  treat_missing_data = var.metrics[each.key].treat_missing_data
}

resource "aws_cloudwatch_metric_alarm" "count" {
  for_each =  toset(var.create_count_alarms)

  alarm_name        = format("%s-%s-count",var.prefix,each.key)
  alarm_description = format("%s count for %s",each.key,var.description)

  comparison_operator       = var.metrics[each.key].comparison_operator
  evaluation_periods        = try(var.evaluation_periods[each.key],var.default_evaluation_periods)
  threshold                 = try(var.threshold_count[each.key],var.default_threshold_count)


  metric_name = var.metrics[each.key].metric_name
  namespace   = var.metrics[each.key].namespace
  period      = try(var.period[each.key],var.default_period)
  statistic   = var.metrics[each.key].stat
  unit        = try(var.metrics[each.key].unit,null)

  dimensions = {
    Region         = var.cloudfront_region
    DistributionId = split("/",var.cloudfront_distribution_arn)[1]
  }

  alarm_actions             = coalesce(var.alarm_actions,var.actions)
  ok_actions                = coalesce(var.ok_actions,var.actions)
  insufficient_data_actions = coalesce(var.insufficient_data_actions,var.actions)

  treat_missing_data = var.metrics[each.key].treat_missing_data
}
