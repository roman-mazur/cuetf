package data

azurerm_network_manager: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_network_manager")
	close({
		timeouts?: #timeouts
		cross_tenant_scopes?: [...close({
			management_groups?: [...string]
			subscriptions?:     [...string]
			tenant_id?:         string
		})]

		// A description of the Network Manager.
		description?: string

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Network Manager.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A list of configuration deployment type configured on the Network Manager.
		scope_accesses?: [...string]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		scope?: [...close({
			management_group_ids?: [...string]
			subscription_ids?:     [...string]
		})]
	})

	#timeouts: close({read?: string})
}
