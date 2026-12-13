package res

azurerm_virtual_machine_restore_point: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_restore_point")
	close({
		timeouts?: #timeouts

		// Whether the Consistency Mode of the Virtual Machine Restore Point is set to `CrashConsistent`.
		crash_consistency_mode_enabled?: bool

		// A list of disks that will be excluded from the Virtual Machine Restore Point.
		excluded_disks?: [...string]
		id?:             string

		// The name of the Virtual Machine Restore Point.
		name!: string

		// The ID of the Virtual Machine Restore Point Collection the Virtual Machine
		// Restore Point will be associated with.
		virtual_machine_restore_point_collection_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
