# Seqera Platform pre-run script: installs an unreleased nf-databricks build.
# Nextflow loads plugins before main.nf runs, so this can't live in the pipeline.
# Paste it into Launch > Advanced settings > Pre-run script.

NFDB_VERSION=0.2.0
NFDB_URL=https://github.com/weronikasosnowskaseqera/nf-databricks-example/releases/download/nf-databricks-${NFDB_VERSION}/nf-databricks-${NFDB_VERSION}.zip

PLUGINS_DIR=${NXF_PLUGINS_DIR:-${NXF_HOME:-$HOME/.nextflow}/plugins}
mkdir -p "$PLUGINS_DIR/nf-databricks-$NFDB_VERSION"
curl -fsSL "$NFDB_URL" -o /tmp/nf-databricks.zip
unzip -qo /tmp/nf-databricks.zip -d "$PLUGINS_DIR/nf-databricks-$NFDB_VERSION"
