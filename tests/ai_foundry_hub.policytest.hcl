policytest {
  targets = ["ai_foundry_hub.policy.hcl"]
}

# What the module builds when only the required inputs are given.
resource "azurerm_ai_foundry" "module_defaults" {
  attrs = {
    public_network_access = "Disabled"
  }
}

resource "azurerm_ai_foundry" "public_access_on" {
  expect_failure = true
  attrs = {
    public_network_access = "Enabled"
  }
}

resource "azurerm_ai_foundry" "public_access_not_set" {
  expect_failure = true
  attrs = {
    public_network_access = null
  }
}
