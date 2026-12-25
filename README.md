> **Part of the [QorVertex live demo](https://qorvertex.com).** A small sample application that shows one part of Larkspan Outfitters, a fictional retailer whose repositories span two generations of technology, coupled through shared databases, message queues and API contracts. It is intentionally minimal and not production code.

# terraform-modules

> **Larkspan Outfitters is a fictional company.** This repository is sample code
> written for the QorVertex demo; the business, its people and its data are invented.

The Terraform modules every Larkspan team builds with. The cloud team owns this
repository; the layers call it by git tag, each at the version it last moved to:

```hcl
module "log_archive" {
  source = "git::https://github.com/qorvertex-demo/larkspan-terraform-modules.git//modules/s3-bucket?ref=v1.0.0"
  ...
}
```

| module | what | calls |
|---|---|---|
| `tags` | the tags every resource carries | |
| `kms-key` | a customer-managed key with an alias | `tags` |
| `s3-bucket` | a private, encrypted bucket | `tags`, `kms-key` |
| `security-group` | one port from a list of CIDR blocks | `tags` |
| `rds-postgres` | PostgreSQL in the database subnets | `tags`, `kms-key`, `security-group` |
| `ec2-fleet` | an auto-scaling group from one launch template | `tags`, `security-group` |

`scripts/validate.sh` runs `terraform fmt` and `validate` in each module.
