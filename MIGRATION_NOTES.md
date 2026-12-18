# Migration Notes

- Removed undeclared `aws_s3_bucket_ownership_controls` dependency from `aws_s3_bucket_acl` resource block to resolve validation failures.
- Organized root module code cleanly into standard layout files (`versions.tf`, `data.tf`, `locals.tf`, `main.tf`, `variables.tf`, `outputs.tf`).
- Created a standard consumer example under `examples/simple/` demonstrating correct module source usage and variable configuration.