include { fromQuery } from 'plugin/nf-databricks'

// Adds two columns computed from the label
process TRANSFORM {
    input:
    path rows

    output:
    path 'labels.tsv'

    script:
    """
    printf 'id\\tlabel\\tlabel_upper\\tlabel_length\\n' > labels.tsv
    awk -F'\\t' 'BEGIN { OFS="\\t" } { print \$1, \$2, toupper(\$2), length(\$2) }' ${rows} >> labels.tsv
    """
}

workflow {
    main:
    // read the table through the SQL warehouse, one tab-separated line per row
    rows = channel.fromQuery(params.query, db: 'databricks')
        .map { row -> row.join('\t') }
        .collectFile(name: 'rows.tsv', newLine: true, sort: { line -> line.tokenize('\t')[0] as long })

    result = TRANSFORM(rows)

    publish:
    labels = result
}

// written to outputDir, a Unity Catalog volume (see nextflow.config)
output {
    labels {
        path '.'
    }
}
