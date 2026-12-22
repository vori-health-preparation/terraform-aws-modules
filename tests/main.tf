module "call_center" {
  source                   = "../modules/aws-connect"
  identity_management_type = "SAML"
  instance_alias           = "aws-connect-module-test"
  create_admin_user        = true
  admin_user_info = {
    name     = "test-admin"
    password = "test-only-not-recommended-to-hard-code-or-even-use-identity-management-type-that-requires-password-here-in-terraform-SAML-used-here-throw-error-when-password-specified" # error for saml, but handled
    identity_info = {
      email           = "test@example.com" # error for saml, but handled
      first_name      = "test"
      last_name       = "admin"
      secondary_email = "test2@example.com"
    }
  }
}
