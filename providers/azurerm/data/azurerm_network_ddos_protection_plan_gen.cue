package data

azurerm_network_ddos_protection_plan: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_network_ddos_protection_plan")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Network DDoS Protection Plan.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A list of IDs of the Virtual Networks associated with this DDoS Protection Plan.
		virtual_network_ids?: [...string]
	})

	#timeouts: close({read?: string})
}
