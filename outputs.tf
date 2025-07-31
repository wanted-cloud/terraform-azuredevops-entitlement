output "entitlement" {
  value = var.identity.type == "group" ? azuredevops_group_entitlement.this[0] : (
    var.identity.type == "user" ? azuredevops_user_entitlement.this[0] : (
      var.identity.type == "service_principal" ? azuredevops_service_principal_entitlement.this[0] : null
    )
  )
  description = "The entitlement resource created by the module, which can be a user, group, or service principal."
} 