package data

azurerm_eventgrid_domain_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventgrid_domain_topic")
	close({
		timeouts?: #timeouts

		// The name of the EventGrid Domain Topic domain.
		domain_name!: string
		id?:          string

		// The name of the EventGrid Domain Topic resource.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
