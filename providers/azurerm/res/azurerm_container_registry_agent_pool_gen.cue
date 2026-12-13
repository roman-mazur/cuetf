package res

azurerm_container_registry_agent_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry_agent_pool")
	close({
		timeouts?: #timeouts

		// Name of Azure Container Registry to create an Agent Pool for.
		container_registry_name!: string
		id?:                      string

		// VMSS instance count.
		instance_count?: number

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Azure Container Registry Agent Pool.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Sets the VM your agent pool will run on.
		tier?: string

		// The ID of the Virtual Network Subnet Resource where the agent machines will be running.
		virtual_network_subnet_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
