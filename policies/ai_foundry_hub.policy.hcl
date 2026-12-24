# The secure default of this module's Azure AI Foundry hubs. In an HCP Terraform or Terraform Enterprise
# policy set it checks every azurerm_ai_foundry in a plan, whichever module or resource block it comes from.
policy {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 5.0.0, < 6.0.0"
    }
  }
}

resource_policy "azurerm_ai_foundry" "public_access_off" {
  enforcement_level = "advisory"

  enforce {
    condition     = attrs.public_network_access == "Disabled"
    error_message = "Set public_network_access to Disabled, so that the hub can be reached only through a private endpoint. Ignore this if people have to use the hub from the internet."
  }
}
