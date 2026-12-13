package res

azurerm_storage_mover_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_mover_project")
	close({
		timeouts?: #timeouts

		// A description for this Storage Mover Project.
		description?: string
		id?:          string

		// The name which should be used for this Storage Mover Project.
		name!: string

		// The ID of the Storage Mover for this Storage Mover Project.
		storage_mover_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
