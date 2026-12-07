resource "azuread_group" "lab" {
  for_each = {
    support    = "P18-Support"
    operations = "P18-Operations"
    licensing  = "P18-License-Ready"
  }

  display_name     = each.value
  security_enabled = true
}

resource "azuread_group_member" "jordan" {
  for_each = toset([])

  group_object_id  = azuread_group.lab[each.key].object_id
  member_object_id = azuread_user.jordan.object_id
}
