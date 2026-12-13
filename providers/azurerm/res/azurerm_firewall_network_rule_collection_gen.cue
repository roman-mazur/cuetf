package res

import "list"

azurerm_firewall_network_rule_collection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_firewall_network_rule_collection")
	close({
		rule!:     matchN(1, [#rule, list.MinItems(1) & [...#rule]])
		timeouts?: #timeouts

		// The action the rule will apply to matching traffic.
		action!: string

		// The name of the Firewall in which the Network Rule Collection should be created.
		azure_firewall_name!: string
		id?:                  string

		// The name of the Network Rule Collection which must be unique within the Firewall.
		name!: string

		// The priority of the rule collection.
		priority!: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#rule: close({
		// A description for the rule.
		description?: string

		// Either a list of destination IP addresses and/or IP ranges, or a list of
		// destination [Service
		// Tags](https://learn.microsoft.com/azure/virtual-network/service-tags-overview#available-service-tags).
		destination_addresses?: [...string]

		// A list of destination FQDNS for the rule.
		destination_fqdns?: [...string]

		// A list of destination IP Group IDs for the rule.
		destination_ip_groups?: [...string]

		// A list of destination ports.
		destination_ports!: [...string]

		// The name of the rule.
		name!: string

		// A list of protocols.
		protocols!: [...string]

		// A list of source IP addresses and/or IP ranges.
		source_addresses?: [...string]

		// A list of IP Group IDs for the rule.
		source_ip_groups?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
