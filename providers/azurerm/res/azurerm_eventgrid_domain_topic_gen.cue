package res

azurerm_eventgrid_domain_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_domain_topic")
	close({
		timeouts?: #timeouts

		// The name of the EventGrid Domain.
		domain_name!: string
		id?:          string

		// The name of the EventGrid Domain Topic resource.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
