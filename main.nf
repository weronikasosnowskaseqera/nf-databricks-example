include { fromQuery } from 'plugin/nf-databricks'

workflow {
    // the identity Databricks resolved: the service principal behind the Workload Identity credential
    channel.fromQuery('SELECT current_user()', db: 'databricks').view { "Connected as: ${it[0]}" }

    channel.fromQuery(params.query, db: 'databricks').view()
}
