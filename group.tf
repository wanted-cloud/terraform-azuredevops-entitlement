resource "azuredevops_group_entitlement" "this" {
  count        = var.identity.type == "group" ? 1 : 0
  display_name = var.identity.display_name != "" ? var.identity.display_name : null
  origin_id    = var.identity.origin_id != "" ? var.identity.origin_id : null
  origin       = var.identity.origin != "" ? var.identity.origin : null

  account_license_type = var.account_license_type != "" ? var.account_license_type : null
  licensing_source     = var.licensing_source != "" ? var.licensing_source : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azuredevops_group_entitlement"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azuredevops_group_entitlement"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azuredevops_group_entitlement"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azuredevops_group_entitlement"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}