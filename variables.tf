variable "public_key_content" {
  description = "Content of the public key"
  type        = string
  default     = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQCWJVSG+4484D2btq3pPuVccYMmow9Q31IU4nDcZKfkBuYr61ms/DORZmgIsbpfx42XSnIlb3AtvL4DBaIdczkeEMm6r/iJUW5dHNUYj3W0g4rpbN4WoiMeVBts9JORyAchd9xRVNzbbyGr/RckY1PUp0UvNtpayG73kTa0MWUU9AKmCUmOfGOzaWf8uAUG7R1EqxjZdV39TYq0ahY0yGF96lU9I3FZCL3NZTGBb18CMM4dq1/+4z8QsoSTDD83ZXRXBr5ZI/P+vltym5sdpGoBuz2mxL1+8bUf+2HMnaHMfai2958svVB72QYtIPurvI2GJh45cYImvPPeH6CGxKPxx8pHNZ5R5q57YpJovjxOPpsgF1bbCsGR7cCHIbSPkVMWKgPbQOc5viIyGfuwZVAYxpGDOXQjjthCOBm/LGy3zhfe9fZs7uWb+a/4FUxRLNNPTVpnPmYqORAcQQ13Dwd8EE0uIknDQY9ArZzLepOP1k6K65ymRyNb6ey62h0o1Zs= kristianmeier@Kristians-MacBook-Air.local"
}

variable "notification_email" {
  description = "Email address for notifications"
  type        = string
  default     = "kristiankassoemeier@gmail.com"
}

variable "s3_buckets" {
  description = "A list of S3 bucket names"
  type        = list(string)
  default     = ["kkm-terraform-cloudfront-bucket", "kkm-terraform-vpc-flow-logs-bucket"]
}

