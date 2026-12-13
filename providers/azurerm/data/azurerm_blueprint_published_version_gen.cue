package data

azurerm_blueprint_published_version: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_blueprint_published_version")
	close({
		timeouts?: #timeouts

		// The name of the Blueprint Definition.
		blueprint_name!: string

		// The description of the Blueprint Published Version.
		description?: string

		// The display name of the Blueprint Published Version.
		display_name?: string
		id?:           string

		// The ID of the Management Group / Subscription where this Blueprint Definition is stored.
		scope_id!:      string
		last_modified?: string

		// The target scope.
		target_scope?: string

		// The type of the Blueprint.
		type?: string

		// The Version name of the Published Version of the Blueprint Definition.
		version!:      string
		time_created?: string
	})

	#timeouts: close({read?: string})
}
