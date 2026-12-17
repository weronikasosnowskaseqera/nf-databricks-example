#!/usr/bin/env nextflow

/*
 * Reads rows from a Databricks table with the nf-databricks plugin and
 * summarises them in a task. Authentication comes from the environment
 * (workload identity token file), never from this repository.
 */

include { fromQuery } from 'plugin/nf-databricks'

process SUMMARISE {
    publishDir params.outdir, mode: 'copy'

    input:
    path rows

    output:
    path 'summary.txt'

    script:
    """
    echo "rows: \$(wc -l < ${rows})" > summary.txt
    echo "first: \$(head -n 1 ${rows})" >> summary.txt
    """
}

workflow {
    // which identity Databricks resolved: the service principal when federation works
    fromQuery('SELECT current_user()', db: 'databricks')
        .view { row -> "Connected to Databricks as: ${row[0]}" }

    rows = fromQuery(params.query, db: 'databricks')

    rows.view { row -> "Row: ${row}" }

    rows
        .map { row -> row.join(',') }
        .collectFile(name: 'rows.csv', newLine: true)
        | SUMMARISE
}
