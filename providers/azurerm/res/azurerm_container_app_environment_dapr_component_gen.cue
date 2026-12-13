package res

azurerm_container_app_environment_dapr_component: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_app_environment_dapr_component")
	close({
		metadata?: matchN(1, [#metadata, [...#metadata]])
		secret?:   matchN(1, [#secret, [...#secret]])
		timeouts?: #timeouts

		// The Dapr Component Type. For example `state.azure.blobstorage`.
		component_type!: string

		// The ID of the Container App Managed Environment for this Dapr Component.
		container_app_environment_id!: string
		id?:                           string

		// Whether the Dapr sidecar should continue initialisation if the component fails to load.
		ignore_errors?: bool

		// The timeout for component initialisation as a `ISO8601` formatted string. e.g. `5s`, `2h`, `1m`.
		init_timeout?: string

		// The name for this Dapr component.
		name!: string

		// A list of scopes to which this component applies.
		scopes?: [...string]

		// The version of the component.
		version!: string
	})

	#metadata: close({
		// The name of the Metadata configuration item.
		name!: string

		// The name of a secret specified in the `secrets` block that contains the value
		// for this metadata configuration item.
		secret_name?: string

		// The value for this metadata configuration item.
		value?: string
	})

	#secret: close({
		// The identity to use for accessing Key Vault reference.
		identity?: string

		// The Key Vault Secret ID. This can be a versioned or version-less ID.
		key_vault_secret_id?: string

		// The Secret name.
		name!: string

		// The value for this secret.
		value?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
