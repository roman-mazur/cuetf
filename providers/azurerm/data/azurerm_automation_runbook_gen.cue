package data

azurerm_automation_runbook: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_automation_runbook")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account the runbook belongs to.
		automation_account_name!: string

		// The content of the Runbook.
		content?: string

		// The description of the Runbook.
		description?: string
		id?:          string

		// The Azure Region in which the resource exists.
		location?: string

		// The activity-level tracing of the Runbook.
		log_activity_trace_level?: number

		// The Progress log option of the Runbook.
		log_progress?: bool

		// The Verbose log option of the Runbook.
		log_verbose?: bool

		// The name of the Automation Runbook.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The type of Runbook.
		runbook_type?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
