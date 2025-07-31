<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azuredevops-entitlement

Terraform building block for management users or groups entitlements.

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_azuredevops"></a> [azuredevops](#requirement\_azuredevops) (>= 1.11.0)

## Providers

The following providers are used by this module:

- <a name="provider_azuredevops"></a> [azuredevops](#provider\_azuredevops) (>= 1.11.0)

## Required Inputs

No required inputs.

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_account_license_type"></a> [account\_license\_type](#input\_account\_license\_type)

Description: The type of license to assign to the user or group. Possible values are 'express', 'stakeholder', 'basic', 'advanced', 'visualstudioenterprise'.

Type: `string`

Default: `"basic"`

### <a name="input_identity"></a> [identity](#input\_identity)

Description: The user, service principal, or group to assign the entitlement to.

Type:

```hcl
object({
    type           = optional(string, "group")
    display_name   = optional(string, "")
    principal_name = optional(string, "")
    origin_id      = optional(string, "")
    origin         = optional(string, "aad")
  })
```

Default: `{}`

### <a name="input_licensing_source"></a> [licensing\_source](#input\_licensing\_source)

Description: The source of the licensing (e.g. Account. MSDN etc.).

Type: `string`

Default: `"auto"`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

## Outputs

The following outputs are exported:

### <a name="output_entitlement"></a> [entitlement](#output\_entitlement)

Description: The entitlement resource created by the module, which can be a user, group, or service principal.

## Resources

The following resources are used by this module:

- [azuredevops_group_entitlement.this](https://registry.terraform.io/providers/microsoft/azuredevops/latest/docs/resources/group_entitlement) (resource)
- [azuredevops_service_principal_entitlement.this](https://registry.terraform.io/providers/microsoft/azuredevops/latest/docs/resources/service_principal_entitlement) (resource)
- [azuredevops_user_entitlement.this](https://registry.terraform.io/providers/microsoft/azuredevops/latest/docs/resources/user_entitlement) (resource)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/..."
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "template" {
    source = "../.."
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->