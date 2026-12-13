package data

azurerm_eventgrid_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventgrid_topic")
	close({
		timeouts?: #timeouts

		// The Endpoint associated with the EventGrid Topic.
		endpoint?: string
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the EventGrid Topic resource.
		name!: string

		// The Primary Shared Access Key associated with the EventGrid Topic.
		primary_access_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Secondary Shared Access Key associated with the EventGrid Topic.
		secondary_access_key?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
