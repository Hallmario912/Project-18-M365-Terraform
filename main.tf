variable "tenant_domain" {
  type = string
}

resource "random_password" "jordan" {
  length           = 24
  min_upper        = 2
  min_lower        = 2
  min_numeric      = 2
  min_special      = 2
  override_special = "!#%*+-_"
}

resource "azuread_user" "jordan" {
  display_name          = "P18 Jordan Ellis"
  user_principal_name   = "p18-jordan-ellis@${var.tenant_domain}"
  mail_nickname         = "p18-jordan-ellis"
  department            = "Operations"
  usage_location        = "US"
  account_enabled       = false
  password              = random_password.jordan.result
  force_password_change = true
}