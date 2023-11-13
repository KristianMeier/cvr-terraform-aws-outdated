variable "cloudfront_bucket_name" {
  description = "The name of the CloudFront bucket"
  type        = string
  default     = "kkm-terraform-cloudfront-bucket"
}

variable "flow_logs_bucket" {
  description = "value of the flow logs bucket"
  type        = string
  default     = "kkm-terraform-logs-bucket"
}