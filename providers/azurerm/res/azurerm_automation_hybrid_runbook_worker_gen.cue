package res

azurerm_automation_hybrid_runbook_worker: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_hybrid_runbook_worker")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Hybrid Worker is created.
		automation_account_name!: string
		id?:                      string

		// The IP address of assigned machine.
		ip?: string

		// Last Heartbeat from the Worker.
		last_seen_date_time?: string

		// The registration time of the worker machine.
		registration_date_time?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Virtual Machine used for this HybridWorker.
		vm_resource_id!: string

		// The name of the HybridWorker Group.
		worker_group_name!: string

		// The ID of this HybridWorker in UUID notation.
		worker_id!: string

		// The name of HybridWorker.
		worker_name?: string

		// The type of the HybridWorker, the.
		worker_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
