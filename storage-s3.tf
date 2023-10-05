# resource "aws_s3_bucket" "my_bucket" {
#   bucket = "krille-unikt-navn-hihi"
# }

# resource "aws_s3_bucket_server_side_encryption_configuration" "my_bucket_sse" {
#   bucket = aws_s3_bucket.my_bucket.id

#   rule {
#     apply_server_side_encryption_by_default {
#       sse_algorithm = "AES256"
#     }
#   }
# }

# resource "aws_s3_bucket_lifecycle_configuration" "my_bucket_lifecycle" {
#   bucket = aws_s3_bucket.my_bucket.id

#   rule {
#     id     = "log"
#     status = "Enabled"

#     transition {
#       days          = 90
#       storage_class = "GLACIER"
#     }

#     expiration {
#       days = 365
#     }
#   }
# }

### This block works in vcs-workdflow and non-vcs
resource "aws_iam_policy" "s3_access_policy" {
  name        = "S3AccessPolicy"
  description = "My policy that grants read and write access to a specific S3 bucket"
  policy      = jsonencode(var.s3_access_policy)
}

# resource "aws_iam_role" "ec2_s3_access_role" {
#   name               = "EC2S3AccessRole"
#   assume_role_policy = data.aws_iam_policy_document.ec2_assume_role_policy.json
# }


# resource "aws_iam_role_policy_attachment" "attach_s3_access_policy" {
#   policy_arn = aws_iam_policy.s3_access_policy.arn
#   role       = aws_iam_role.ec2_s3_access_role.name
# }

# resource "aws_iam_instance_profile" "ec2_access_profile" {
#   name = "EC2S3AccessProfile"
#   role = aws_iam_role.ec2_s3_access_role.name
# }

# resource "aws_s3_bucket_versioning" "my_bucket_versioning" {
#   bucket = aws_s3_bucket.my_bucket.id

#   versioning_configuration {
#     status = "Enabled"
#   }
# }

# resource "aws_s3_bucket_policy" "my_bucket_policy" {
#   bucket = aws_s3_bucket.my_bucket.id
#   policy = jsonencode(var.s3_bucket_policy)
# }
