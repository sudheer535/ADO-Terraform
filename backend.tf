terraform {
  backend "azurerm" {
    use_oidc             = true                                    # Can also be set via `ARM_USE_OIDC` environment variable.
    use_azuread_auth     = true                                    # Can also be set via `ARM_USE_AZUREAD` environment variable.
    tenant_id            = "f38ff38e-c315-4172-8bf9-93494ebfd762"  # Can also be set via `ARM_TENANT_ID` environment variable.
    client_id            = "8a693b61-ac24-4017-9f4e-135cf72f78b7"  # Can also be set via `ARM_CLIENT_ID` environment variable.
    storage_account_name = "adoterraform0234"                              # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "prod-state"                               # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "prod.terraform.tfstate"                # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
}
