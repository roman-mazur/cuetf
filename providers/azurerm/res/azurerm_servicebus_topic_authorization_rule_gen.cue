package res

azurerm_servicebus_topic_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_servicebus_topic_authorization_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the ServiceBus Topic Authorization Rule resource.
		name!:   string
		listen?: bool

		// The ID of the ServiceBus Topic.
		topic_id!:                          string
		manage?:                            bool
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
