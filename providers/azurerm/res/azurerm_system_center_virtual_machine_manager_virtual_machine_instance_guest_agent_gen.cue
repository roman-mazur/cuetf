package res

azurerm_system_center_virtual_machine_manager_virtual_machine_instance_guest_agent: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_system_center_virtual_machine_manager_virtual_machine_instance_guest_agent")
	close({
		timeouts?: #timeouts
		id?:       string

		// The password that is used to connect to the System Center Virtual Machine
		// Manager Virtual Machine Instance Guest Agent.
		password!: string

		// The provisioning action that is used to define the different types of
		// operations for the System Center Virtual Machine Manager Virtual Machine
		// Instance Guest Agent.
		provisioning_action?: string

		// The ID of the Hybrid Compute Machine where this System Center Virtual Machine
		// Manager Virtual Machine Instance Guest Agent is stored.
		scoped_resource_id!: string

		// The username that is used to connect to the System Center Virtual Machine
		// Manager Virtual Machine Instance Guest Agent.
		username!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
