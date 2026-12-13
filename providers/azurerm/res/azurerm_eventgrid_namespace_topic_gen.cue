package res

azurerm_eventgrid_namespace_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_namespace_topic")
	close({
		timeouts?: #timeouts

		// Event retention for the namespace topic expressed in days.
		event_retention_in_days?: number

		// The ID of the Event Grid Namespace.
		eventgrid_namespace_id!: string
		id?:                     string

		// The name which should be used for this Event Grid Namespace Topic.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
