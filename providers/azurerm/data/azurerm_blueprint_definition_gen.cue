package data

azurerm_blueprint_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_blueprint_definition")
	close({
		timeouts?: #timeouts

		// The description of the Blueprint Definition.
		description?: string

		// The display name of the Blueprint Definition.
		display_name?: string
		id?:           string

		// The timestamp of when this last modification was saved to the Blueprint Definition.
		last_modified?: string

		// The name of the Blueprint.
		name!: string

		// The ID of the Subscription or Management Group, as the scope at which the
		// blueprint definition is stored.
		scope_id!: string

		// The target scope.
		target_scope?: string

		// The timestamp of when this Blueprint Definition was created.
		time_created?: string

		// A list of versions published for this Blueprint Definition.
		versions?: [...string]
	})

	#timeouts: close({read?: string})
}
