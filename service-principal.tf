resource "azuredevops_service_principal_entitlement" "this" {
  count = var.identity.type == "service_principal" ? 1 : 0

  origin_id = var.identity.origin_id != "" ? var.identity.origin_id : null
  origin    = var.identity.origin != "" ? var.identity.origin : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azuredevops_service_principal_entitlement"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azuredevops_service_principal_entitlement"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azuredevops_service_principal_entitlement"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azuredevops_service_principal_entitlement"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}