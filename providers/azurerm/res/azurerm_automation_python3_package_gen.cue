package res

azurerm_automation_python3_package: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_python3_package")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Python3 Package is created.
		automation_account_name!: string

		// The URL of the python package.
		content_uri!: string

		// The version of the python3 package.
		content_version?: string

		// The hash algorithm used to hash the content of the python3 package.
		hash_algorithm?: string

		// The hash value of the content.
		hash_value?: string
		id?:         string

		// The name which should be used for this Automation Python3 Package.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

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
