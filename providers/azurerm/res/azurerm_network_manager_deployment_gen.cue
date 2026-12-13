package res

azurerm_network_manager_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_deployment")
	close({
		timeouts?: #timeouts

		// A list of Network Manager Configuration IDs which should be aligned with `scope_access`.
		configuration_ids!: [...string]
		id?:                string

		// The Azure Region in which to provision the resource.
		location!: string

		// The ID of the Network Manager.
		network_manager_id!: string

		// The configuration deployment type.
		scope_access!: string

		// A mapping of key-value pairs that can be used to keep the deployment up with
		// the Network Manager configurations and rules.
		triggers?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
