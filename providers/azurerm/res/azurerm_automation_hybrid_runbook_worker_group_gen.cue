package res

azurerm_automation_hybrid_runbook_worker_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_hybrid_runbook_worker_group")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Runbook Worker Group is created.
		automation_account_name!: string

		// The name of resource type `azurerm_automation_credential` to use for hybrid worker.
		credential_name?: string
		id?:              string

		// The name which should be used for this Automation Account Runbook Worker Group.
		name!: string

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
