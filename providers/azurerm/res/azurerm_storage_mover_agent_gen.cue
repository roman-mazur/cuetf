package res

azurerm_storage_mover_agent: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_mover_agent")
	close({
		timeouts?: #timeouts

		// The fully qualified ID of the Hybrid Compute resource for the Storage Mover Agent.
		arc_virtual_machine_id!: string

		// The Hybrid Compute resource's unique SMBIOS ID.
		arc_virtual_machine_uuid!: string

		// A description for this Storage Mover Agent.
		description?: string
		id?:          string

		// The name which should be used for this Storage Mover Agent.
		name!: string

		// The ID of the Storage Mover that this Agent should be connected to.
		storage_mover_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
