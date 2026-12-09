data "azurerm_key_vault_secret" "certificate_content" {
  for_each     = { for k, v in var.iothub_certificates : k => v if v.certificate_content_key_vault_id != null && v.certificate_content_key_vault_secret_name != null }
  name         = each.value.certificate_content_key_vault_secret_name
  key_vault_id = each.value.certificate_content_key_vault_id
}
resource "azurerm_iothub_certificate" "iothub_certificates" {
  for_each = var.iothub_certificates

  certificate_content = each.value.certificate_content != null ? each.value.certificate_content : try(data.azurerm_key_vault_secret.certificate_content[each.key].value, null)
  iothub_name         = each.value.iothub_name
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  is_verified         = each.value.is_verified

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

