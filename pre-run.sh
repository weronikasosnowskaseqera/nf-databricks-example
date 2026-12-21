# Seqera Platform pre-run script: installs unreleased nf-databricks and xpack-databricks builds.
# Paste it into Launch > Advanced settings > Pre-run script.
# nf-databricks 0.2.0 bundles an nf-sqldb that needs Nextflow < 26
export NXF_VER=25.10.0
R=https://github.com/weronikasosnowskaseqera/nf-databricks-example/releases/download
P=${NXF_PLUGINS_DIR:-${NXF_HOME:-$HOME/.nextflow}/plugins}
for p in nf-databricks-0.2.0 xpack-databricks-0.2.3-wif; do
  mkdir -p "$P/$p"
  curl -fsSL "$R/$p/$p.zip" -o /tmp/$p.zip
  unzip -qo /tmp/$p.zip -d "$P/$p"
done
