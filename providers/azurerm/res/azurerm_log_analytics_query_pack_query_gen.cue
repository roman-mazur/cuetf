package res

azurerm_log_analytics_query_pack_query: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_query_pack_query")
	close({
		timeouts?: #timeouts

		// The additional properties that can be set for the Log Analytics Query Pack Query.
		additional_settings_json?: string

		// The body of the Log Analytics Query Pack Query.
		body!: string

		// A list of the related categories for the function.
		categories?: [...string]

		// The description of the Log Analytics Query Pack Query.
		description?: string

		// The unique display name for the query within the Log Analytics Query Pack.
		display_name!: string
		id?:           string

		// A unique UUID/GUID which identifies this Log Analytics Query Pack Query - one
		// will be generated if not specified.
		name?: string

		// The ID of the Log Analytics Query Pack.
		query_pack_id!: string

		// A list of the related resource types for the function.
		resource_types?: [...string]

		// A list of the related Log Analytics solutions for the function.
		solutions?: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
