variable "iothub_certificates" {
  description = <<EOT
Map of iothub_certificates, attributes below
Required:
    - certificate_content (or both of the two fields below)
    - certificate_content_key_vault_id (with certificate_content_key_vault_secret_name, reads certificate_content from Key Vault instead)
    - certificate_content_key_vault_secret_name (with certificate_content_key_vault_id, reads certificate_content from Key Vault instead)
    - iothub_name
    - name
    - resource_group_name
Optional:
    - is_verified
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    certificate_content                       = optional(string)
    certificate_content_key_vault_id          = optional(string)
    certificate_content_key_vault_secret_name = optional(string)
    iothub_name                               = string
    name                                      = string
    resource_group_name                       = string
    is_verified                               = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        v.certificate_content != null || (v.certificate_content_key_vault_id != null && v.certificate_content_key_vault_secret_name != null)
      )
    ])
    error_message = "must set certificate_content, or both certificate_content_key_vault_id and certificate_content_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        (v.certificate_content_key_vault_id == null) == (v.certificate_content_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both certificate_content_key_vault_id and certificate_content_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        can(regex("^[0-9a-zA-Z-]{1,}$", v.name))
      )
    ])
    error_message = "[from validate.IoTHubName: must match ^[0-9a-zA-Z-]{1,}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        can(regex("^[0-9a-zA-Z-]{1,}$", v.iothub_name))
      )
    ])
    error_message = "[from validate.IoTHubName: must match ^[0-9a-zA-Z-]{1,}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_certificates : (
        v.certificate_content == null || (length(v.certificate_content) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

