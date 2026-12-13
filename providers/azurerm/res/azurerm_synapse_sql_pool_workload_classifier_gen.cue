package res

azurerm_synapse_sql_pool_workload_classifier: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_sql_pool_workload_classifier")
	close({
		timeouts?: #timeouts

		// The session context value that a request can be classified against.
		context?: string

		// The workload classifier end time for classification. It's of the `HH:MM` format in UTC time zone.
		end_time?: string
		id?:       string

		// The workload classifier importance.
		importance?: string

		// The label value that a request can be classified against.
		label?: string

		// The workload classifier member name used to classified against.
		member_name!: string

		// The name which should be used for this Synapse SQL Pool Workload Classifier.
		name!: string

		// The workload classifier start time for classification. It's of the `HH:MM`
		// format in UTC time zone.
		start_time?: string

		// The ID of the Synapse SQL Pool Workload Group.
		workload_group_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
