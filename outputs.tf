output "dynatrace_tag_rules_id" {
  description = "Map of id values across all dynatrace_tag_rules, keyed the same as var.dynatrace_tag_rules except keys with no id are omitted"
  value       = { for k, v in azurerm_dynatrace_tag_rules.dynatrace_tag_rules : k => v.id if v.id != null && length(v.id) > 0 }
}
output "dynatrace_tag_rules_log_rule" {
  description = "Map of log_rule values across all dynatrace_tag_rules, keyed the same as var.dynatrace_tag_rules except keys with no log_rule are omitted"
  value       = { for k, v in azurerm_dynatrace_tag_rules.dynatrace_tag_rules : k => one(v.log_rule) if v.log_rule != null && length(v.log_rule) > 0 }
}
output "dynatrace_tag_rules_metric_rule" {
  description = "Map of metric_rule values across all dynatrace_tag_rules, keyed the same as var.dynatrace_tag_rules except keys with no metric_rule are omitted"
  value       = { for k, v in azurerm_dynatrace_tag_rules.dynatrace_tag_rules : k => one(v.metric_rule) if v.metric_rule != null && length(v.metric_rule) > 0 }
}
output "dynatrace_tag_rules_monitor_id" {
  description = "Map of monitor_id values across all dynatrace_tag_rules, keyed the same as var.dynatrace_tag_rules except keys with no monitor_id are omitted"
  value       = { for k, v in azurerm_dynatrace_tag_rules.dynatrace_tag_rules : k => v.monitor_id if v.monitor_id != null && length(v.monitor_id) > 0 }
}
output "dynatrace_tag_rules_name" {
  description = "Map of name values across all dynatrace_tag_rules, keyed the same as var.dynatrace_tag_rules except keys with no name are omitted"
  value       = { for k, v in azurerm_dynatrace_tag_rules.dynatrace_tag_rules : k => v.name if v.name != null && length(v.name) > 0 }
}

