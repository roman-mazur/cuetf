package res

azurerm_eventhub_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventhub_authorization_rule")
	close({
		timeouts?: #timeouts

		// The name of the EventHub.
		eventhub_name!: string
		id?:            string

		// The name of the EventHub Authorization Rule resource.
		name!:   string
		listen?: bool

		// The name of the grandparent EventHub Namespace.
		namespace_name!: string
		manage?:         bool

		// The name of the resource group in which to create the resource.
		resource_group_name!:               string
		primary_connection_string?:         string
		primary_connection_string_alias?:   string
		primary_key?:                       string
		secondary_connection_string?:       string
		secondary_connection_string_alias?: string
		secondary_key?:                     string
		send?:                              bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
