package res

azurerm_subscription_template_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_subscription_template_deployment")
	close({
		timeouts?: #timeouts

		// The Debug Level which should be used for this Subscription Template Deployment.
		debug_level?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Subscription Template Deployment.
		name!: string

		// The JSON Content of the Outputs of the ARM Template Deployment.
		output_content?: string

		// The contents of the ARM Template parameters file - containing a JSON list of parameters.
		parameters_content?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The contents of the ARM Template which should be deployed into this Subscription.
		template_content?: string

		// The ID of the Template Spec Version to deploy into the Subscription.
		template_spec_version_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
