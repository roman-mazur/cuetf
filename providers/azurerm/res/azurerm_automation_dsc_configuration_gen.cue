package res

azurerm_automation_dsc_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_dsc_configuration")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the DSC Configuration is created.
		automation_account_name!: string

		// The PowerShell DSC Configuration script.
		content_embedded!: string

		// Description to go with DSC Configuration.
		description?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// Verbose log option.
		log_verbose?: bool

		// The name of the DSC Configuration.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		state?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
