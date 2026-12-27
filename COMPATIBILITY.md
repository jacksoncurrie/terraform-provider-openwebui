# Compatibility

This fork preserves the existing `openwebui_*` resource and data-source names.
Compatibility covers two independent axes: the provider's Terraform schema and
the Open WebUI server API.

## Provider releases

The first independently published release from the inherited `master` branch is
**v2.0.0**, not a v1 patch or minor release. The inherited branch already made
breaking changes after Docktape v1.2.0: it raised the minimum Open WebUI
version to v0.11.0 and removed the inert `data_json` and `meta_json` knowledge
attributes.

From the v2.0.0 baseline:

- **Patch releases** contain backward-compatible fixes, documentation changes,
  and dependency or CI maintenance.
- **Minor releases** may add resources, data sources, optional attributes, and
  support for new Open WebUI versions. They must not break existing
  configurations or stored state.
- **Major releases** are required for removing or renaming resources or
  attributes, changing attribute types or defaults incompatibly, changing
  resource identity, or otherwise requiring configuration changes.

A change to stored-state shape requires a resource schema-version bump and an
explicit state upgrader. Tests must start with state from the previous schema
version and prove a subsequent empty plan. Supporting a new Open WebUI version
is not, by itself, a reason to break the provider schema.

## Open WebUI versions

Only versions exercised by the live acceptance suite are advertised as tested.
The inherited documentation currently covers Open WebUI v0.11.0 through
v0.12.0. Newer or older versions are not implicitly supported merely because a
request succeeds during development.

Version-specific fields must have a version gate or a documented fallback.
New stable Open WebUI versions enter the candidate compatibility matrix before
their support is documented.

## Migrating from `docktape/openwebui`

Review the v2 upgrade differences above, back up the Terraform state, and use a
non-production state copy to rehearse the migration. Update the required
provider to:

```hcl
openwebui = {
  source  = "jacksoncurrie/openwebui"
  version = "~> 2.0"
}
```

Run `terraform init -upgrade`, then replace the provider source recorded in
state:

```shell
terraform state replace-provider \
  registry.terraform.io/docktape/openwebui \
  registry.terraform.io/jacksoncurrie/openwebui
```

The following plan must be reviewed before apply. A clean plan is expected
only when the configuration does not depend on removed attributes and the
server meets the documented minimum. Resolve every other diff before applying.
The migration is complete only after the reviewed apply and a subsequent empty
refresh/plan.
