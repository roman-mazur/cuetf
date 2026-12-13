package data

azurerm_kusto_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_kusto_cluster")
	close({
		timeouts?: #timeouts

		// The Kusto Cluster URI to be used for data ingestion.
		data_ingestion_uri?: string
		id?:                 string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the Kusto Cluster.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The FQDN of the Azure Kusto Cluster.
		uri?: string
	})

	#timeouts: close({read?: string})
}
