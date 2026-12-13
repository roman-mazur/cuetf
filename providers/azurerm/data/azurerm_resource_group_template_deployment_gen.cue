package data

azurerm_resource_group_template_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_resource_group_template_deployment")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this Resource Group Template Deployment.
		name!: string

		// The JSON Content of the Outputs of the ARM Template Deployment.
		output_content?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
