# Terraform AWS Modules

## AWS Connect Module

### SAML Usage Example

```hcl
module "call_center" {
  source                   = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect?ref=v1.0.0-beta"
  identity_management_type = "SAML"
  instance_alias           = "aws-connect-module-test"
  create_admin_user        = true
  admin_user_info = {
    name     = "test-admin"
    identity_info = {
      first_name      = "test"
      last_name       = "admin"
      secondary_email = "test@example.com"
    }
  }
}
```

My [call-center](https://github.com/vori-health-preparation/call-center) repo has used the modules created in this repo. You can check it for examples.
