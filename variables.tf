variable "dynatrace_tag_rules" {
  description = <<EOT
Map of dynatrace_tag_rules, attributes below
Required:
    - monitor_id
    - name
Optional:
    - log_rule (block):
        - filtering_tag (optional, block):
            - action (required)
            - name (required)
            - value (required)
        - send_activity_logs_enabled (optional)
        - send_azure_active_directory_logs_enabled (optional)
        - send_subscription_logs_enabled (optional)
    - metric_rule (block):
        - filtering_tag (optional, block):
            - action (required)
            - name (required)
            - value (required)
        - sending_metrics_enabled (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    monitor_id = string
    name       = string
    log_rule = optional(object({
      filtering_tag = optional(list(object({
        action = string
        name   = string
        value  = string
      })))
      send_activity_logs_enabled               = optional(bool)
      send_azure_active_directory_logs_enabled = optional(bool)
      send_subscription_logs_enabled           = optional(bool)
    }))
    metric_rule = optional(object({
      filtering_tag = optional(list(object({
        action = string
        name   = string
        value  = string
      })))
      sending_metrics_enabled = optional(bool)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dynatrace_tag_rules : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dynatrace_tag_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.monitor_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.dynatrace_tag_rules : (
        v.log_rule == null || (v.log_rule.filtering_tag == null || alltrue([for item in v.log_rule.filtering_tag : (contains(["Include", "Exclude"], item.action))]))
      )
    ])
    error_message = "must be one of: \"Include\", \"Exclude\""
  }
  validation {
    condition = alltrue([
      for k, v in var.dynatrace_tag_rules : (
        v.log_rule == null || (v.log_rule.filtering_tag == null || alltrue([for item in v.log_rule.filtering_tag : (length(item.name) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dynatrace_tag_rules : (
        v.log_rule == null || (v.log_rule.filtering_tag == null || alltrue([for item in v.log_rule.filtering_tag : (length(item.value) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dynatrace_tag_rules : (
        v.metric_rule == null || (v.metric_rule.filtering_tag == null || alltrue([for item in v.metric_rule.filtering_tag : (contains(["Include", "Exclude"], item.action))]))
      )
    ])
    error_message = "must be one of: \"Include\", \"Exclude\""
  }
  validation {
    condition = alltrue([
      for k, v in var.dynatrace_tag_rules : (
        v.metric_rule == null || (v.metric_rule.filtering_tag == null || alltrue([for item in v.metric_rule.filtering_tag : (length(item.name) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dynatrace_tag_rules : (
        v.metric_rule == null || (v.metric_rule.filtering_tag == null || alltrue([for item in v.metric_rule.filtering_tag : (length(item.value) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
}

