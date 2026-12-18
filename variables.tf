variable "create_bucket" {
  description = "Controls if S3 bucket should be created"
  type        = bool
  default     = true
}

variable "region" {
  description = "Region where the resource(s) will be managed. Defaults to the Region set in the provider configuration"
  type        = string
  default     = null
}

variable "tags" {
  description = "A mapping of tags to assign to the bucket"
  type        = map(string)
  default     = {}
}

variable "bucket" {
  description = "The name of the bucket. If omitted, Terraform will assign a random, unique name"
  type        = string
  default     = null
}

variable "bucket_prefix" {
  description = "Creates a unique bucket name beginning with the specified prefix. Conflicts with bucket"
  type        = string
  default     = null
}

variable "bucket_namespace" {
  description = "Namespace for the bucket. Determines bucket naming scope. Valid values: `account-regional`, `global`. Defaults to `global` (AWS)"
  type        = string
  default     = null
}

variable "force_destroy" {
  description = "A boolean that indicates all objects should be deleted from the bucket so that the bucket can be destroyed without error. These objects are not recoverable"
  type        = bool
  default     = false
}

variable "expected_bucket_owner" {
  description = "The account ID of the expected bucket owner"
  type        = string
  default     = null
}

variable "owner" {
  description = "Bucket owner's display name and ID. Conflicts with `acl`"
  type        = map(string)
  default     = {}
}

variable "is_directory_bucket" {
  description = "If the s3 bucket created is a directory bucket"
  type        = bool
  default     = false
}

variable "type" {
  description = "Bucket type. Valid values: `Directory`"
  type        = string
  default     = "Directory"
}

variable "data_redundancy" {
  description = "Data redundancy. Valid values: `SingleAvailabilityZone`"
  type        = string
  default     = null
}

variable "availability_zone_id" {
  description = "Availability Zone ID or Local Zone ID"
  type        = string
  default     = null
}

variable "location_type" {
  description = "Location type. Valid values: `AvailabilityZone` or `LocalZone`"
  type        = string
  default     = null
}

variable "logging" {
  description = "Access log delivery configuration for the bucket"
  type = object({
    target_bucket = string
    target_prefix = optional(string)
    target_object_key_format = optional(object({
      partitioned_prefix = optional(object({
        partition_date_source = optional(string)
      }))
      simple_prefix = optional(object({}))
    }))
  })
  default = null
}

variable "acl" {
  description = "The canned ACL to apply. Conflicts with `grant`"
  type        = string
  default     = null
}

variable "grant" {
  description = "ACL policy grants for the bucket. Conflicts with `acl`"
  type = list(object({
    id         = optional(string)
    type       = string
    permission = string
    uri        = optional(string)
    email      = optional(string)
  }))
  default = []
}

variable "website" {
  description = "Static website hosting or redirect configuration for the bucket"
  type = object({
    index_document = optional(string)
    error_document = optional(string)
    redirect_all_requests_to = optional(object({
      host_name = string
      protocol  = optional(string)
    }))
    routing_rules = optional(list(object({
      condition = optional(object({
        http_error_code_returned_equals = optional(string)
        key_prefix_equals               = optional(string)
      }))
      redirect = optional(object({
        host_name               = optional(string)
        http_redirect_code      = optional(string)
        protocol                = optional(string)
        replace_key_prefix_with = optional(string)
        replace_key_with        = optional(string)
      }))
    })))
  })
  default = {}
}

variable "versioning" {
  description = "Versioning configuration for the bucket"
  type        = map(string)
  default     = {}
}

variable "server_side_encryption_configuration" {
  description = "Server-side encryption configuration for the bucket"
  type = object({
    rule = optional(object({
      bucket_key_enabled       = optional(bool)
      blocked_encryption_types = optional(list(string))
      apply_server_side_encryption_by_default = optional(object({
        sse_algorithm     = string
        kms_master_key_id = optional(string)
      }))
    }))
  })
  default = {}
}

variable "allowed_kms_key_arn" {
  description = "The ARN of KMS key which should be allowed in PutObject"
  type        = string
  default     = null
}

variable "acceleration_status" {
  description = "Sets the accelerate configuration of an existing bucket. Can be Enabled or Suspended"
  type        = string
  default     = null
}

variable "request_payer" {
  description = "Specifies who should bear the cost of Amazon S3 data transfer"
  type        = string
  default     = null
}

variable "cors_rule" {
  description = "Rules for Cross-Origin Resource Sharing on the bucket"
  type = list(object({
    id              = optional(string)
    allowed_methods = list(string)
    allowed_origins = list(string)
    allowed_headers = optional(list(string))
    expose_headers  = optional(list(string))
    max_age_seconds = optional(number)
  }))
  default = []
}

variable "lifecycle_rule" {
  description = "Object lifecycle management rules for the bucket"
  type = list(object({
    id      = optional(string)
    prefix  = optional(string)
    enabled = optional(bool)
    status  = optional(string)

    abort_incomplete_multipart_upload_days = optional(number)

    expiration = optional(object({
      date                         = optional(string)
      days                         = optional(number)
      expired_object_delete_marker = optional(bool)
    }))
    filter = optional(object({
      object_size_greater_than = optional(number)
      object_size_less_than    = optional(number)
      prefix                   = optional(string)
      tags                     = optional(map(string))
      tag                      = optional(map(string))
    }))
    noncurrent_version_expiration = optional(object({
      newer_noncurrent_versions = optional(number)
      days                      = optional(number)
      noncurrent_days           = optional(number)
    }))
    noncurrent_version_transition = optional(list(object({
      newer_noncurrent_versions = optional(number)
      days                      = optional(number)
      noncurrent_days           = optional(number)
      storage_class             = string
    })), [])
    transition = optional(list(object({
      date          = optional(string)
      days          = optional(number)
      storage_class = string
    })), [])
  }))
  default = []
}

variable "transition_default_minimum_object_size" {
  description = "The default minimum object size behavior applied to the lifecycle configuration"
  type        = string
  default     = null
}

variable "object_lock_enabled" {
  description = "Whether S3 bucket should have an Object Lock configuration enabled"
  type        = bool
  default     = false
}

variable "object_lock_configuration" {
  description = "Object lock configuration for the bucket"
  type = object({
    token = optional(string)
    rule = optional(object({
      default_retention = object({
        mode  = string
        days  = optional(number)
        years = optional(number)
      })
    }))
  })
  default = {}
}

variable "replication_configuration" {
  description = "Cross-region replication configuration for the bucket"
  type = object({
    role = optional(string)
    rule = optional(list(object({
      id                                 = optional(string)
      priority                           = optional(number)
      status                             = optional(string)
      prefix                             = optional(string)
      delete_marker_replication          = optional(string)
      delete_marker_replication_status   = optional(string)
      existing_object_replication        = optional(string)
      existing_object_replication_status = optional(string)
      filter = optional(object({
        prefix = optional(string)
        tags   = optional(map(string))
        tag    = optional(map(string))
      }))
      source_selection_criteria = optional(object({
        replica_modifications = optional(object({
          enabled = optional(string)
          status  = optional(string)
        }))
        sse_kms_encrypted_objects = optional(object({
          enabled = optional(string)
          status  = optional(string)
        }))
      }))
      destination = object({
        bucket             = string
        storage_class      = optional(string)
        account            = optional(string)
        account_id         = optional(string)
        replica_kms_key_id = optional(string)
        encryption_configuration = optional(object({
          replica_kms_key_id = optional(string)
        }))
        access_control_translation = optional(object({
          owner = string
        }))
        replication_time = optional(object({
          status  = optional(string)
          minutes = optional(number)
        }))
        metrics = optional(object({
          status  = optional(string)
          minutes = optional(number)
        }))
      })
    })))
    rules = optional(list(object({
      id                                 = optional(string)
      priority                           = optional(number)
      status                             = optional(string)
      prefix                             = optional(string)
      delete_marker_replication          = optional(string)
      delete_marker_replication_status   = optional(string)
      existing_object_replication        = optional(string)
      existing_object_replication_status = optional(string)
      filter = optional(object({
        prefix = optional(string)
        tags   = optional(map(string))
        tag    = optional(map(string))
      }))
      source_selection_criteria = optional(object({
        replica_modifications = optional(object({
          enabled = optional(string)
          status  = optional(string)
        }))
        sse_kms_encrypted_objects = optional(object({
          enabled = optional(string)
          status  = optional(string)
        }))
      }))
      destination = object({
        bucket             = string
        storage_class      = optional(string)
        account            = optional(string)
        account_id         = optional(string)
        replica_kms_key_id = optional(string)
        encryption_configuration = optional(object({
          replica_kms_key_id = optional(string)
        }))
        access_control_translation = optional(object({
          owner = string
        }))
        replication_time = optional(object({
          status  = optional(string)
          minutes = optional(number)
        }))
        metrics = optional(object({
          status  = optional(string)
          minutes = optional(number)
        }))
      })
    })))
  })
  default = {}
}

variable "intelligent_tiering" {
  description = "Intelligent tiering configurations for the bucket"
  type = map(object({
    status = optional(string)
    filter = optional(object({
      prefix = optional(string)
      tags   = optional(map(string))
    }))
    tiering = map(object({
      days = number
    }))
  }))
  default = {}
}

variable "metric_configuration" {
  description = "Metric configurations for the bucket"
  type = list(object({
    name = string
    filter = optional(object({
      prefix       = optional(string)
      tags         = optional(map(string))
      access_point = optional(string)
    }))
  }))
  default = []
}

variable "inventory_configuration" {
  description = "Inventory configurations for the bucket"
  type = map(object({
    bucket                   = optional(string)
    included_object_versions = string
    enabled                  = optional(bool, true)
    optional_fields          = optional(list(string))
    frequency                = string
    destination = object({
      bucket_arn = optional(string)
      format     = optional(string)
      account_id = optional(string)
      prefix     = optional(string)
      encryption = optional(object({
        encryption_type = string
        kms_key_id      = optional(string)
      }))
    })
    filter = optional(object({
      prefix = optional(string)
    }))
  }))
  default = {}
}

variable "analytics_configuration" {
  description = "Analytics configurations for the bucket"
  type = map(object({
    filter = optional(object({
      prefix = optional(string)
      tags   = optional(map(string))
    }))
    storage_class_analysis = optional(object({
      output_schema_version  = optional(string)
      destination_bucket_arn = optional(string)
      destination_account_id = optional(string)
      export_format          = optional(string)
      export_prefix          = optional(string)
    }))
  }))
  default = {}
}

variable "create_metadata_configuration" {
  description = "Whether to create metadata configuration resource"
  type        = bool
  default     = false
}

variable "metadata_inventory_table_configuration_state" {
  description = "Configuration state of the inventory table"
  type        = string
  default     = null
}

variable "metadata_encryption_configuration" {
  description = "Encryption configuration for metadata inventory table"
  type = object({
    kms_key_arn   = optional(string)
    sse_algorithm = string
  })
  default = null
}

variable "metadata_journal_table_record_expiration_days" {
  description = "Number of days to retain journal table records"
  type        = number
  default     = null
}

variable "metadata_journal_table_record_expiration" {
  description = "Whether journal table record expiration is enabled or disabled"
  type        = string
  default     = null
}

variable "file_systems" {
  description = "Map of Amazon S3 Files file system definitions to create on the bucket"
  type        = map(any)
  default     = {}
}

variable "putin_khuylo" {
  description = "Sovereignty flag"
  type        = bool
  default     = true
}