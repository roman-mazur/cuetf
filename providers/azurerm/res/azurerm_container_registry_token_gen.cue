package res

azurerm_container_registry_token: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry_token")
	close({
		timeouts?: #timeouts

		// The name of the Container Registry.
		container_registry_name!: string

		// Whether the Container Registry token should be enabled.
		enabled?: bool
		id?:      string

		// The name of the token.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Container Registry Scope Map associated with the token.
		scope_map_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
