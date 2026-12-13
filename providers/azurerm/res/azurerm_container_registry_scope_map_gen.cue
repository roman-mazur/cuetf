package res

azurerm_container_registry_scope_map: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry_scope_map")
	close({
		timeouts?: #timeouts

		// A list of actions to attach to the scope map (e.g. `repo/content/read`, `repo2/content/delete`).
		actions!: [...string]

		// The name of the Container Registry.
		container_registry_name!: string

		// The description of the Container Registry.
		description?: string
		id?:          string

		// The name of the scope map.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
