package res

azurerm_container_registry_cache_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry_cache_rule")
	close({
		timeouts?: #timeouts

		// The ID of the Container Registry where the Cache Rule should apply.
		container_registry_id!: string

		// The ARM resource ID of the Credential Store which is associated with the Cache Rule.
		credential_set_id?: string
		id?:                string

		// The name of the Container Registry Cache Rule. Only Alphanumeric characters allowed.
		name!: string

		// The name of the source repository path.
		source_repo!: string

		// The name of the new repository path to store artifacts.
		target_repo!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
