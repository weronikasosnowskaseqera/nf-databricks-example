# nf-databricks-example

A small Nextflow pipeline that reads a Databricks table with
[nf-databricks](https://github.com/nextflow-io/nf-databricks) on **Seqera Platform**, authenticating
with a **workload identity** instead of a personal access token.

It prints the identity Databricks resolved (`SELECT current_user()`) and the rows of `params.query`.

> Needs nf-databricks **0.2.0**, which is not published yet. The pre-run script installs it.

## Setup

1. In Databricks, create a [federation policy](https://docs.databricks.com/aws/en/dev-tools/auth/oauth-federation-policy)
   on the service principal that trusts Seqera Platform's issuer, audience and subject.
2. Give the service principal access to the SQL warehouse and the table in `params.query`.

## Launch on Seqera Platform

1. Add this repository as a pipeline.
2. Use a Workload Identity credential with the service principal's application ID.
3. Set `databricks_warehouse`. The workspace host comes from the Workload Identity credential.
4. Paste [`pre-run.sh`](pre-run.sh) into **Advanced settings > Pre-run script**. It downloads the
   plugin build from this repo's `nf-databricks-0.2.0` release into the Nextflow plugins directory.
