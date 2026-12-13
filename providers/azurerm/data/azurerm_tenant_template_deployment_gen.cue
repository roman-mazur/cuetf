package data

azurerm_tenant_template_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_tenant_template_deployment")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this Tenant Template Deployment.
		name!: string

		// The JSON Content of the Outputs of the ARM Template Deployment.
		output_content?: string
	})

	#timeouts: close({read?: string})
}
