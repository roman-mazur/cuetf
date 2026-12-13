package res

azurerm_monitor_data_collection_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_data_collection_endpoint")
	close({
		timeouts?: #timeouts

		// The endpoint used for accessing configuration, e.g.,
		// `https://mydce-abcd.eastus-1.control.monitor.azure.com`.
		configuration_access_endpoint?: string

		// A description for the Data Collection Endpoint.
		description?: string
		id?:          string

		// The immutable ID of the Data Collection Endpoint.
		immutable_id?: string

		// The kind of the Data Collection Endpoint.
		kind?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The endpoint used for ingesting logs, e.g.,
		// `https://mydce-abcd.eastus-1.ingest.monitor.azure.com`.
		logs_ingestion_endpoint?: string

		// The endpoint used for ingesting metrics, e.g.,
		// `https://mydce-abcd.eastus-1.metrics.ingest.monitor.azure.com`.
		metrics_ingestion_endpoint?: string

		// The name which should be used for this Data Collection Endpoint.
		name!: string

		// Whether network access from public internet to the Data Collection Endpoint are allowed.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
