package data

azurerm_ip_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_ip_group")
	close({
		timeouts?: #timeouts

		// A list of CIDRs or IP addresses.
		cidrs?: [...string]

		// A list of Firewall IDs.
		firewall_ids?: [...string]

		// A list of Firewall Policy IDs.
		firewall_policy_ids?: [...string]
		id?:                  string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the IP Group.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
