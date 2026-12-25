# A private, encrypted S3 bucket. Encrypted with the caller's key, or with a key
# of its own when none is given.
module "tags" {
  source      = "../tags"
  name        = var.name
  environment = var.environment
  team        = var.team
}

module "key" {
  source      = "../kms-key"
  count       = var.kms_key_arn == null ? 1 : 0
  alias       = "${var.name}-s3"
  environment = var.environment
  team        = var.team
}

locals {
  kms_key_arn = var.kms_key_arn != null ? var.kms_key_arn : module.key[0].key_arn
}

resource "aws_s3_bucket" "this" {
  bucket = var.name
  tags   = module.tags.tags
}

# ACLs are off: the bucket owner owns every object (AWS's default since 2023).
resource "aws_s3_bucket_ownership_controls" "this" {
  bucket = aws_s3_bucket.this.id
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id
  versioning_configuration {
    status = var.versioning ? "Enabled" : "Suspended"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = local.kms_key_arn
    }
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
  bucket                  = aws_s3_bucket.this.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
