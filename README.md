# nf-databricks-example (xpack-databricks)

A small Nextflow pipeline on **Seqera Platform** that reads a Databricks table, transforms it, and
writes the result to a Unity Catalog volume, authenticating with a **workload identity** instead of a
personal access token.

1. Reads the rows of `params.query` with [nf-databricks](https://github.com/nextflow-io/nf-databricks).
2. Adds two columns computed from the label (`TRANSFORM`).
3. Publishes `labels.tsv` to `databricks://<catalog>/<schema>/Volumes/<volume>/results` with
   xpack-databricks. That is the address of a Databricks data-link in Seqera Platform, so the run's
   **Outputs** tab opens the result in Data Explorer.

> Needs nf-databricks **0.2.0** and xpack-databricks **0.2.3-wif**, which are not published. The
> pre-run script installs both from this repo's releases. The `main` branch is the simpler read-only demo.

## Setup

In Databricks, for the service principal of the Workload Identity credential:

1. Create a [federation policy](https://docs.databricks.com/aws/en/dev-tools/auth/oauth-federation-policy)
   that trusts Seqera Platform's issuer, audience and subject.
2. Turn on the **Databricks SQL access** entitlement, and grant **Can use** on the SQL warehouse.
3. Grant `USE CATALOG`, `USE SCHEMA` and `SELECT` on the table in `params.query`.
4. Create a volume for the results (Catalog Explorer > schema > **Create > Volume**) and grant the
   service principal `READ VOLUME` and `WRITE VOLUME` on it.

In Seqera Platform:

5. In **Data Explorer**, make sure the workspace has a Databricks data-link for the catalog
   (`databricks://workspace`). Without it the run still writes the file, but the **Outputs** tab can't
   show it.

## Launch

1. Pipeline: this repository, revision `xpack-databricks`.
2. Credential: the Workload Identity credential with the service principal's application ID.
3. Parameters:

    ```yaml
    databricks_warehouse: <warehouse id>
    volume: <volume name>
    ```

4. Paste [`pre-run.sh`](pre-run.sh) into **Advanced settings > Pre-run script**.

xpack-databricks also needs a Seqera license (`NXF_XPACK_LICENSE`) in the launch environment.
