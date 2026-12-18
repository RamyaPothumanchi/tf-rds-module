data "aws_region" "current" {
  count = local.create_bucket ? 1 : 0

  region = var.region
}

data "aws_caller_identity" "current" {
  count = local.create_bucket ? 1 : 0
}

data "aws_partition" "current" {
  count = local.create_bucket ? 1 : 0
}