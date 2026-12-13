package res

azurerm_automation_job_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_job_schedule")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Job Schedule is created.
		automation_account_name!: string
		id?:                      string

		// The UUID identifying the Automation Job Schedule.
		job_schedule_id?: string

		// A map of key/value pairs corresponding to the arguments that can be passed to the Runbook.
		parameters?: [string]: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Resource Manager ID of the Automation Job Schedule.
		resource_manager_id?: string

		// Name of a Hybrid Worker Group the Runbook will be executed on.
		run_on?: string

		// The name of a Runbook to link to a Schedule. It needs to be in the same
		// Automation Account as the Schedule and Job Schedule.
		runbook_name!: string

		// The name of the Schedule.
		schedule_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
