package res

azurerm_resource_group_template_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_resource_group_template_deployment")
	close({
		timeouts?: #timeouts

		// The Debug Level which should be used for this Resource Group Template Deployment.
		debug_level?: string

		// The Deployment Mode for this Resource Group Template Deployment.
		deployment_mode!: string
		id?:              string

		// The name which should be used for this Resource Group Template Deployment.
		name!: string

		// The JSON Content of the Outputs of the ARM Template Deployment.
		output_content?: string

		// The contents of the ARM Template parameters file - containing a JSON list of parameters.
		parameters_content?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The contents of the ARM Template which should be deployed into this Resource Group.
		template_content?: string

		// The ID of the Template Spec Version to deploy.
		template_spec_version_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
