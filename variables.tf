variable "postgresql_flexible_server_databases" {
  description = <<EOT
Map of postgresql_flexible_server_databases, attributes below
Required:
    - name
    - server_id
Optional:
    - charset
    - collation
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name      = string
    server_id = string
    charset   = optional(string)
    collation = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_databases : (
        (length(v.name) >= 1 && length(v.name) <= 63) && (can(regex("^[a-zA-Z-_]", v.name))) && (can(regex("^[a-zA-Z0-9-_]+$", v.name)))
      )
    ])
    error_message = "all of: must be between 1 and 63 characters; must begin with a letter, `-` or `_`; must only contain numbers, characters and `-`, `_`"
  }
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_databases : (
        can(regex("^(/[^/]+/[^/]+)+$", v.server_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

