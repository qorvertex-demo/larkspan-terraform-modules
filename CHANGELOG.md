# Changelog

## v2.0.0 (breaking)

- `s3-bucket`: `acl` is gone. Buckets enforce bucket-owner ownership, and
  `versioning` (default on) is new. A caller setting `acl` must drop it.
- `rds-postgres`: `allowed_cidrs` is renamed `ingress_cidrs`, as in
  `security-group` and `ec2-fleet`. The default engine is PostgreSQL 16.4.

## v1.1.0

- `rds-postgres`: `backup_retention_days` (default 7).
- `ec2-fleet`: `min_size`, for a fleet that may scale in below its desired size.

## v1.0.0

The first release: `tags`, `kms-key`, `s3-bucket`, `security-group`,
`rds-postgres`, `ec2-fleet`.
