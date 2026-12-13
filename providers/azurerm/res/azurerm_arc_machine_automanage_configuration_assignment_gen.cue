package res

azurerm_arc_machine_automanage_configuration_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_arc_machine_automanage_configuration_assignment")
	close({
		timeouts?: #timeouts

		// The ARM resource ID of the Arc Machine to assign the Automanage Configuration to.
		arc_machine_id!: string

		// The ARM resource ID of the Automanage Configuration to assign to the Virtual Machine.
		configuration_id!: string
		id?:               string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
