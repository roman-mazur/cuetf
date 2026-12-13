package res

azurerm_automation_credential: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_credential")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Credential is created.
		automation_account_name!: string

		// The description associated with this Automation Credential.
		description?: string
		id?:          string

		// The name of the Credential.
		name!: string

		// The password associated with this Automation Credential.
		password!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The username associated with this Automation Credential.
		username!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
