package res

azurerm_storage_mover_job_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_mover_job_definition")
	close({
		timeouts?: #timeouts

		// The name of the Storage Mover Agent to assign for new Job Runs of this
		// Storage Mover Job Definition.
		agent_name?: string

		// The strategy to use for copy.
		copy_mode!: string

		// A description for this Storage Mover Job Definition.
		description?: string
		id?:          string

		// The name which should be used for this Storage Mover Job Definition.
		name!: string

		// The name of the Storage Mover Source Endpoint.
		source_name!: string

		// The sub path to use when reading from the Storage Mover Source Endpoint.
		source_sub_path?: string

		// The ID of the Storage Mover Project.
		storage_mover_project_id!: string

		// The name of the Storage Mover Target Endpoint.
		target_name!: string

		// The sub path to use when writing to the Storage Mover Target Endpoint.
		target_sub_path?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
