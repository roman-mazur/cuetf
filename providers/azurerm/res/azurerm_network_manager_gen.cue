package res

import "list"

azurerm_network_manager: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager")
	close({
		scope!:    matchN(1, [#scope, list.MaxItems(1) & list.MinItems(1) & [...#scope]])
		timeouts?: #timeouts
		cross_tenant_scopes?: [...close({
			management_groups?: [...string]
			subscriptions?:     [...string]
			tenant_id?:         string
		})]

		// A description of the Network Manager.
		description?: string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name which should be used for this Network Manager.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A list of configuration deployment types.
		scope_accesses?: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#scope: close({
		// A list of Management Group IDs.
		management_group_ids?: [...string]

		// A list of subscription IDs.
		subscription_ids?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
