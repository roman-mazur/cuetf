package res

azurerm_eventhub_namespace_schema_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventhub_namespace_schema_group")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this schema group.
		name!: string

		// The ID of the EventHub Namespace.
		namespace_id!: string

		// The compatibility of this schema group.
		schema_compatibility!: string

		// The Type of this schema group.
		schema_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
