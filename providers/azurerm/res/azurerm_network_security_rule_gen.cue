package res

azurerm_network_security_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_security_rule")
	close({
		timeouts?: #timeouts

		// Whether network traffic is allowed or denied.
		access!: string

		// A description for this rule.
		description?: string

		// CIDR or destination IP range or * to match any IP. Tags such as
		// `VirtualNetwork`, `AzureLoadBalancer` and `Internet` can also be used.
		// Besides, it also supports all available Service Tags like `Sql.WestEurope`,
		// `Storage.EastUS`, etc. You can list the available service tags with the CLI:
		// `az network list-service-tags --location westcentralus`. For further
		// information see [Azure CLI - az network
		// list-service-tags](https://learn.microsoft.com/cli/azure/network?view=azure-cli-latest#az-network-list-service-tags).
		destination_address_prefix?: string

		// List of destination address prefixes. Tags may not be used.
		destination_address_prefixes?: [...string]

		// A List of destination Application Security Group IDs.
		destination_application_security_group_ids?: [...string]

		// Destination Port or Range. Integer or range between `0` and `65535` or `*` to match any.
		destination_port_range?: string

		// List of destination ports or port ranges.
		destination_port_ranges?: [...string]

		// The direction specifies if rule will be evaluated on incoming or outgoing traffic.
		direction!: string
		id?:        string

		// The name of the security rule. This needs to be unique across all Rules in
		// the Network Security Group.
		name!: string

		// The name of the Network Security Group that we want to attach the rule to.
		network_security_group_name!: string

		// The priority of the rule. The priority number must be unique for each rule in
		// the collection. The lower the priority number, the higher the priority of
		// the rule.
		priority!: number

		// Network protocol this rule applies to.
		protocol!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// CIDR or source IP range or * to match any IP. Tags such as `VirtualNetwork`,
		// `AzureLoadBalancer` and `Internet` can also be used.
		source_address_prefix?: string

		// List of source address prefixes. Tags may not be used.
		source_address_prefixes?: [...string]

		// A List of source Application Security Group IDs.
		source_application_security_group_ids?: [...string]

		// Source Port or Range. Integer or range between `0` and `65535` or `*` to match any.
		source_port_range?: string

		// List of source ports or port ranges.
		source_port_ranges?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
