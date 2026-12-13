package data

azurerm_container_registry_token: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_container_registry_token")
	close({
		timeouts?: #timeouts

		// The Name of the Container Registry where the token exists.
		container_registry_name!: string

		// Whether this Token is enabled.
		enabled?: bool
		id?:      string

		// The name of the Container Registry token.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Scope Map ID used by the token.
		scope_map_id?: string
	})

	#timeouts: close({read?: string})
}
