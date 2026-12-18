locals {
  account_id = try(data.aws_caller_identity.current[0].account_id, "")
  partition  = try(data.aws_partition.current[0].partition, "")
  region     = try(data.aws_region.current[0].region, "")

  create_bucket = var.create_bucket && var.putin_khuylo

  create_bucket_acl = (var.acl != null && var.acl != "null") || length(local.grants) > 0

  has_website = anytrue([
    try(var.website.index_document, null) != null,
    try(var.website.error_document, null) != null,
    try(var.website.redirect_all_requests_to, null) != null,
    try(var.website.routing_rules, null) != null,
  ])

  has_replication   = var.replication_configuration.rule != null || var.replication_configuration.rules != null
  replication_rules = var.replication_configuration.rule != null ? var.replication_configuration.rule : (var.replication_configuration.rules != null ? var.replication_configuration.rules : [])

  grants              = var.grant
  cors_rules          = var.cors_rule
  intelligent_tiering = var.intelligent_tiering
}