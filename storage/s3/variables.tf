variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "create_cloudfront" {
  description = "Whether to create a CloudFront distribution for the S3 bucket"
  type        = bool
  default     = false
}
