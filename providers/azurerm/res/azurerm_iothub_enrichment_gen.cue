package res

azurerm_iothub_enrichment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_enrichment")
	close({
		timeouts?: #timeouts

		// The list of endpoints which will be enriched.
		endpoint_names!: [...string]
		id?:             string

		// The IoTHub name of the enrichment.
		iothub_name!: string

		// The key of the enrichment.
		key!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The value of the enrichment.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
