package data

azurerm_container_registry_scope_map: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_container_registry_scope_map")
	close({
		timeouts?: #timeouts

		// The actions for the Scope Map.
		actions?: [...string]

		// The Name of the Container Registry where the token exists.
		container_registry_name!: string
		description?:             string

		// The name of the Container Registry token.
		name!: string
		id?:   string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
