variable "metrics" {
  type = map
  default = {
    "5XX" = {
      "metric_name" = "5xxErrorRate"
      "stat" = "Average"
      "unit" = "Percent"
      "comparison_operator" = "GreaterThanOrEqualToThreshold"
      "namespace" = "AWS/CloudFront"
      "treat_missing_data" = "notBreaching"
    }
    "4XX" = {
      "metric_name" = "4xxErrorRate"
      "stat" = "Average"
      "unit" = "Percent"
      "comparison_operator" = "GreaterThanOrEqualToThreshold"
      "namespace" = "AWS/CloudFront" 
      "treat_missing_data" = "notBreaching"
    }   
    "requests" = {
      "metric_name" = "Requests"
      "stat" = "Sum"
      "comparison_operator" = "GreaterThanOrEqualToThreshold"
      "namespace" = "AWS/CloudFront" 
      "treat_missing_data" = "notBreaching"
    }            
  }
}

variable "create_percentage_alarms" { default = ["5XX","4XX"] }
variable "create_count_alarms" { default = ["requests"] }

variable "default_threshold_percentage" { default = 10 }
variable "default_threshold_count" { default = 5000 }

variable "default_evaluation_periods" { default = 1 }
variable "default_period" { default = 120 }

variable "threshold_percentage" { default = {} }
variable "threshold_count" { default = {} }

variable "evaluation_periods" { default = {} }
variable "period" { default = {} }

variable "cloudfront_distribution_arn" {}
variable "description" {}
variable "prefix" {}

variable "actions" { default = null }
variable "alarm_actions" { default = null }
variable "ok_actions" { default = null }
variable "insufficient_data_actions" { default = null }

variable "cloudfront_region" { default = "Global"}