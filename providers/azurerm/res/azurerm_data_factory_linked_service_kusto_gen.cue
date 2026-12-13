package res

azurerm_data_factory_linked_service_kusto: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_kusto")
	close({
		timeouts?: #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked Service.
		integration_runtime_name?: string

		// The Kusto Database Name.
		kusto_database_name!: string

		// The URI of the Kusto Cluster endpoint.
		kusto_endpoint!: string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string

		// The Service Principal ID in which to authenticate against the Kusto Database.
		service_principal_id?: string

		// The Service Principal key in which to authenticate against the Kusto Database.
		service_principal_key?: string

		// The Service Principal tenant ID or name in which to authenticate against the Kusto Database.
		tenant?: string

		// Whether to use the Data Factory's Managed Identity to authenticate against the Kusto Database.
		use_managed_identity?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
