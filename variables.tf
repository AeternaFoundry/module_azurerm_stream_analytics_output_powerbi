variable "stream_analytics_output_powerbis" {
  description = <<EOT
Map of stream_analytics_output_powerbis, attributes below
Required:
    - dataset
    - group_id
    - group_name
    - name
    - stream_analytics_job_id
    - table
Optional:
    - token_user_display_name
    - token_user_principal_name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    dataset                   = string
    group_id                  = string
    group_name                = string
    name                      = string
    stream_analytics_job_id   = string
    table                     = string
    token_user_display_name   = optional(string)
    token_user_principal_name = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_powerbis : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_powerbis : (
        can(regex("^(/[^/]+/[^/]+)+$", v.stream_analytics_job_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_powerbis : (
        length(v.dataset) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_powerbis : (
        length(v.table) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_powerbis : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.group_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_powerbis : (
        length(v.group_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_powerbis : (
        v.token_user_principal_name == null || (length(v.token_user_principal_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_powerbis : (
        v.token_user_display_name == null || (length(v.token_user_display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

