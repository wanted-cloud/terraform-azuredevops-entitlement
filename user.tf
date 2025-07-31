resource "azuredevops_user_entitlement" "this" {
  count = var.identity.type == "user" ? 1 : 0

  principal_name = var.identity.principal_name != "" ? var.identity.principal_name : null
  origin_id      = var.identity.origin_id != "" ? var.identity.origin_id : null
  origin         = var.identity.origin != "" ? var.identity.origin : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azuredevops_user_entitlement"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azuredevops_user_entitlement"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azuredevops_user_entitlement"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azuredevops_user_entitlement"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}