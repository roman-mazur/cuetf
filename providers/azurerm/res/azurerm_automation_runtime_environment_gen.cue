package res

azurerm_automation_runtime_environment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_runtime_environment")
	close({
		timeouts?: #timeouts

		// The ID of the Automation Account in which the Automation Runtime Environment is created.
		automation_account_id!: string

		// A description of the Automation Runtime Environment.
		description?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name for the Automation Runtime Environment.
		name!: string

		// A mapping of default packages to be installed in the Automation Runtime
		// Environment. Removing packages will force a new Automation Runtime
		// Environment, adding new packages will update the existing Automation Runtime
		// Environment.
		runtime_default_packages?: [string]: string

		// The programming language used by the Automation Runtime Environment.
		runtime_language!: string

		// The version of the runtime environment.
		runtime_version!: string

		// A mapping of tags which should be assigned to the Automation Runtime Environment.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
