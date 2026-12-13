package res

azurerm_automation_dsc_nodeconfiguration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_dsc_nodeconfiguration")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the DSC Node Configuration is created.
		automation_account_name!: string
		configuration_name?:      string

		// The PowerShell DSC Node Configuration (mof content).
		content_embedded!: string

		// The name of the DSC Node Configuration.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
