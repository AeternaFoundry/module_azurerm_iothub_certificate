variable "iothub_certificates" {
  description = <<EOT
Map of iothub_certificates, attributes below
Required:
    - certificate_content
    - certificate_content_key_vault_id (optional, alternative to certificate_content)
    - certificate_content_key_vault_secret_name (optional, alternative to certificate_content)
    - iothub_name
    - name
    - resource_group_name
Optional:
    - is_verified
EOT

  type = map(object({
    certificate_content                       = string
    certificate_content_key_vault_id          = optional(string)
    certificate_content_key_vault_secret_name = optional(string)
    iothub_name                               = string
    name                                      = string
    resource_group_name                       = string
    is_verified                               = optional(bool)
  }))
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
        length(v.certificate_content) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

