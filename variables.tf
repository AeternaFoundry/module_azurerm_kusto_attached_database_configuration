variable "kusto_attached_database_configurations" {
  description = <<EOT
Map of kusto_attached_database_configurations, attributes below
Required:
    - cluster_id
    - cluster_name
    - database_name
    - location
    - name
    - resource_group_name
Optional:
    - database_name_override
    - database_name_prefix
    - default_principal_modification_kind
    - sharing (block):
        - external_tables_to_exclude (optional)
        - external_tables_to_include (optional)
        - functions_to_exclude (optional)
        - functions_to_include (optional)
        - materialized_views_to_exclude (optional)
        - materialized_views_to_include (optional)
        - tables_to_exclude (optional)
        - tables_to_include (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cluster_id                          = string
    cluster_name                        = string
    database_name                       = string
    location                            = string
    name                                = string
    resource_group_name                 = string
    database_name_override              = optional(string)
    database_name_prefix                = optional(string)
    default_principal_modification_kind = optional(string)
    sharing = optional(object({
      external_tables_to_exclude    = optional(set(string))
      external_tables_to_include    = optional(set(string))
      functions_to_exclude          = optional(set(string))
      functions_to_include          = optional(set(string))
      materialized_views_to_exclude = optional(set(string))
      materialized_views_to_include = optional(set(string))
      tables_to_exclude             = optional(set(string))
      tables_to_include             = optional(set(string))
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
      for k, v in var.kusto_attached_database_configurations : (
        (!can(regex("^[\\s]+$", v.name))) && (can(regex("^[a-zA-Z0-9\\s.-]+$", v.name))) && (length(v.name) >= 0 && length(v.name) <= 40)
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain letters, digits, whitespaces, dashes and dots; must be between 0 and 40 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        (can(regex("^[a-z][a-z0-9\\-]+$", v.cluster_name))) && (length(v.cluster_name) >= 4 && length(v.cluster_name) <= 22)
      )
    ])
    error_message = "all of: must begin with a letter and may only contain alphanumeric characters; must be between 4 and 22 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        ((!can(regex("^[\\s]+$", v.database_name))) && (can(regex("^[a-zA-Z0-9\\s._-]+$", v.database_name))) && (length(v.database_name) >= 0 && length(v.database_name) <= 260)) || (contains(["*"], v.database_name))
      )
    ])
    error_message = "any of: all of: must not consist of whitespaces only; may only contain alphanumeric characters, whitespaces, dashes, underscores and dots; must be between 0 and 260 characters; must be one of: \"*\""
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        v.database_name_override == null || ((!can(regex("^[\\s]+$", v.database_name_override))) && (can(regex("^[a-zA-Z0-9\\s._-]+$", v.database_name_override))) && (length(v.database_name_override) >= 0 && length(v.database_name_override) <= 260))
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain alphanumeric characters, whitespaces, dashes, underscores and dots; must be between 0 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        v.database_name_prefix == null || ((!can(regex("^[\\s]+$", v.database_name_prefix))) && (can(regex("^[a-zA-Z0-9\\s._-]+$", v.database_name_prefix))) && (length(v.database_name_prefix) >= 0 && length(v.database_name_prefix) <= 260))
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain alphanumeric characters, whitespaces, dashes, underscores and dots; must be between 0 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_attached_database_configurations : (
        v.default_principal_modification_kind == null || (contains(["None", "Replace", "Union"], v.default_principal_modification_kind))
      )
    ])
    error_message = "must be one of: \"None\", \"Replace\", \"Union\""
  }
}

