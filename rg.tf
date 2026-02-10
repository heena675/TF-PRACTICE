#for_each +list

resource "azurerm_resource_group" "my_rg" {
  for_each = var.rgs

  name     = each.key
  location = each.value
}

variable "rgs" {
  type = map(string)
}