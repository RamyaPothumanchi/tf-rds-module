module "s3_bucket" {
  source = "../.."

  bucket        = "example-secure-bucket-simple"
  force_destroy = true

  tags = {
    Environment = "development"
    ManagedBy   = "Terraform"
  }
}