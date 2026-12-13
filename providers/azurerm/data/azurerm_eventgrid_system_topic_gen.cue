package data

azurerm_eventgrid_system_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventgrid_system_topic")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Metric Resource ID of the Event Grid System Topic.
		metric_resource_id?: string

		// The name of the Event Grid System Topic resource.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The ID of the Event Grid System Topic ARM Source.
		source_resource_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Topic Type of the Event Grid System Topic.
		topic_type?: string
	})

	#timeouts: close({read?: string})
}
