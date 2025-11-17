resource "azurerm_virtual_network" "this" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
  tags                = var.tags
}

resource "azurerm_network_security_group" "this" {
  name                = var.nsg_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# Create NSG rules (map keyed by rule name for stable for_each)
resource "azurerm_network_security_rule" "this" {
  for_each = { for r in var.nsg_security_rules : r.name => r }

  name                        = each.value.name
  network_security_group_name = azurerm_network_security_group.this.name
  resource_group_name         = var.resource_group_name
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = lookup(each.value, "source_port_range", "*")
  destination_port_range      = lookup(each.value, "destination_port_range", "*")
  source_address_prefix       = lookup(each.value, "source_address_prefix", each.value.source_address_prefix_cidr)
  destination_address_prefix  = lookup(each.value, "destination_address_prefix", each.value.destination_address_prefix_cidr)
  description                 = lookup(each.value, "description", null)
}

# Create subnets from input list
resource "azurerm_subnet" "this" {
  for_each = { for s in var.subnets : s.name => s }

  name                 = each.key
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name

  # Handle address prefixes flexibly; return null when not provided
  address_prefixes = (
    lookup(each.value, "address_prefixes", null) != null ?
    each.value.address_prefixes :
    (
      lookup(each.value, "address_prefix", null) != null ?
      [each.value.address_prefix] :
      null
    )
  )

  service_endpoints = lookup(each.value, "service_endpoints", null)

  dynamic "delegation" {
    for_each = lookup(each.value, "delegations", [])
    content {
      # keep delegation minimal to avoid schema mismatch; add service_delegation only if you declare it in variables.tf
      name = delegation.value.name

      dynamic "service_delegation" {
        # If the delegation map provides service_delegation as a list, iterate it; otherwise default to a single minimal block using the delegation name
        for_each = lookup(delegation.value, "service_delegation", [{ name = delegation.value.name }])
        content {
          name = service_delegation.value.name
        }
      }
    }
  }
}
# Note: private_endpoint_network_policies_enabled and
# private_link_service_network_policies_enabled are not supported
# by some azurerm provider versions; remove them for compatibility
# or upgrade the provider to a version that supports these arguments.



# Explicit association resource (safer across provider versions)
resource "azurerm_subnet_network_security_group_association" "this" {
  for_each = {
    for s in var.subnets : s.name => s
    if lookup(s, "associate_nsg", true) == true
  }

  subnet_id                 = azurerm_subnet.this[each.key].id
  network_security_group_id = azurerm_network_security_group.this.id
}


# Firewall subnet (required for Azure Firewall)
resource "azurerm_subnet" "firewall" {
  name                 = "AzureFirewallSubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.firewall_subnet_prefix]
}

resource "azurerm_public_ip" "firewall" {
  name                = "${var.vnet_name}-firewall-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_firewall" "this" {
  name                = "${var.vnet_name}-firewall"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = "AZFW_VNet"
  sku_tier            = "Standard"

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.firewall.id
    public_ip_address_id = azurerm_public_ip.firewall.id
  }

  tags = var.tags
}

