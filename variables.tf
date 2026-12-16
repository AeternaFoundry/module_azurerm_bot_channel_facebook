variable "bot_channel_facebooks" {
  description = <<EOT
Map of bot_channel_facebooks, attributes below
Required:
    - bot_name
    - facebook_application_id
    - facebook_application_secret (or both of the two fields below)
    - facebook_application_secret_key_vault_id (with facebook_application_secret_key_vault_secret_name, reads facebook_application_secret from Key Vault instead)
    - facebook_application_secret_key_vault_secret_name (with facebook_application_secret_key_vault_id, reads facebook_application_secret from Key Vault instead)
    - location
    - resource_group_name
    - page (block):
        - access_token (required)
        - id (required)
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    bot_name                                          = string
    facebook_application_id                           = string
    facebook_application_secret                       = optional(string)
    facebook_application_secret_key_vault_id          = optional(string)
    facebook_application_secret_key_vault_secret_name = optional(string)
    location                                          = string
    resource_group_name                               = string
    page = list(object({
      access_token = string
      id           = string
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
      for k, v in var.bot_channel_facebooks : (
        length(v.page) >= 1
      )
    ])
    error_message = "Each page list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        v.facebook_application_secret != null || (v.facebook_application_secret_key_vault_id != null && v.facebook_application_secret_key_vault_secret_name != null)
      )
    ])
    error_message = "must set facebook_application_secret, or both facebook_application_secret_key_vault_id and facebook_application_secret_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        (v.facebook_application_secret_key_vault_id == null) == (v.facebook_application_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both facebook_application_secret_key_vault_id and facebook_application_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        (length(v.bot_name) >= 4 && length(v.bot_name) <= 42) && (can(regex("^[a-zA-Z0-9][a-zA-Z0-9_-]*$", v.bot_name)))
      )
    ])
    error_message = "all of: must be between 4 and 42 characters; must start with a letter or digit and may only contain alphanumeric characters, underscores and dashes"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        length(v.facebook_application_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        v.facebook_application_secret == null || (length(v.facebook_application_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        alltrue([for item in v.page : (length(item.id) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_facebooks : (
        alltrue([for item in v.page : (length(item.access_token) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
}

