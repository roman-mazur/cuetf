package res

azurerm_automation_runtime_environment_package: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_runtime_environment_package")
	close({
		timeouts?: #timeouts

		// The ID of the Automation Runtime Environment in which to create this package.
		automation_runtime_environment_id!: string

		// The HTTPS URI of the package content.
		content_uri!: string

		// The version of the package content.
		content_version?: string

		// Whether this is a default package.
		default?: bool

		// The hash algorithm used to hash the content.
		hash_algorithm?: string

		// The hash value of the content.
		hash_value?: string
		id?:         string

		// The name of the package.
		name!: string

		// The size of the package in bytes.
		size_in_bytes?: number

		// The version of the package as reported by the platform.
		version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
