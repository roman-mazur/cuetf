package data

azurerm_template_spec_version: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_template_spec_version")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this Template Spec.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The ARM Template body of the Template Spec Version.
		template_body?: string

		// The Version Name of the Template Spec.
		version!: string
	})

	#timeouts: close({read?: string})
}
