# nf-databricks-example

A small Nextflow pipeline that reads a Databricks table with
[nf-databricks](https://github.com/nextflow-io/nf-databricks), authenticating with a
**workload identity token** instead of a personal access token.

It runs `SELECT current_user()` (to show which identity Databricks resolved), reads rows with
`params.query`, prints them and writes `results/summary.txt`.

> Needs nf-databricks **0.2.0**, which is not published yet. Install it as described below.

## Authentication

Nothing secret lives in this repo. The plugin reads these from the environment of the Nextflow run:

| Variable | Value |
|---|---|
| `DATABRICKS_OIDC_TOKEN_FILEPATH` | Path to a file holding the workload identity (OIDC) token |
| `DATABRICKS_CLIENT_ID` | Application ID of the Databricks service principal (omit for an account-wide policy) |

The service principal needs a [federation policy](https://docs.databricks.com/aws/en/dev-tools/auth/oauth-federation-policy)
that trusts the token's issuer, audience and subject.

## Run locally

```bash
# in the nf-databricks checkout: build and install 0.2.0 into ~/.nextflow/plugins
make install

export DATABRICKS_OIDC_TOKEN_FILEPATH=/path/to/token
export DATABRICKS_CLIENT_ID=<service principal application id>

nextflow run . --databricks_host <workspace-host> --databricks_warehouse <warehouse-id>
```

To rule out the plugin itself, run with a personal access token:

```bash
DATABRICKS_TOKEN=<pat> nextflow run . -profile pat --databricks_host <workspace-host> --databricks_warehouse <warehouse-id>
```

## Run on Seqera Platform

1. Add this repository as a pipeline.
2. In the launch form, set `databricks_host` and `databricks_warehouse`.
3. Paste [`pre-run.sh`](pre-run.sh) into **Advanced settings > Pre-run script**. It downloads the
   plugin build from this repo's releases into the Nextflow plugins directory.
4. Use a Workload Identity credential for the service principal.

## Plugin build

The plugin zip is attached to the `nf-databricks-0.2.0` release of this repo
(`./gradlew assemble` in nf-databricks → `build/distributions/nf-databricks-0.2.0.zip`).
