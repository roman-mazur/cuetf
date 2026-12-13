package res

azurerm_ip_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_ip_group")
	close({
		timeouts?: #timeouts

		// A list of CIDRs or IP addresses.
		cidrs?: [...string]

		// A list of Firewall IDs.
		firewall_ids?: [...string]

		// A list of Firewall Policy IDs.
		firewall_policy_ids?: [...string]
		id?:                  string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the IP group.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
