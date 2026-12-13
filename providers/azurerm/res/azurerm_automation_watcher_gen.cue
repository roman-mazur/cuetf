package res

azurerm_automation_watcher: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_watcher")
	close({
		timeouts?: #timeouts

		// The ID of Automation Account to manage this Watcher.
		automation_account_id!: string

		// A description of this Automation Watcher.
		description?: string

		// A string of etag assigned to this Automation Watcher.
		etag?: string

		// The frequency at which the watcher is invoked.
		execution_frequency_in_seconds!: number
		id?:                             string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Automation Watcher.
		name!: string

		// The name of an existing runbook this watcher is attached to.
		script_name!: string

		// A list of key-value parameters.
		script_parameters?: [string]: string

		// The name of the Hybrid work group the watcher will run on.
		script_run_on!: string

		// The current status of the Automation Watcher.
		status?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
