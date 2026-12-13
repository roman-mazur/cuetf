package res

azurerm_network_manager_admin_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_admin_rule")
	close({
		destination?: matchN(1, [#destination, [...#destination]])
		source?:      matchN(1, [#source, [...#source]])
		timeouts?:    #timeouts

		// The action allowed for this Network Manager Admin Rule.
		action!: string

		// The ID of the Network Manager Admin Rule Collection.
		admin_rule_collection_id!: string

		// A description of the Network Manager Admin Rule.
		description?: string

		// A list of strings that specify the destination port ranges. Specify one or
		// more single port number or port ranges such as `1024-65535`. Use `*` to
		// specify any port.
		destination_port_ranges?: [...string]

		// Whether the traffic matched against the rule in inbound or outbound.
		direction!: string
		id?:        string

		// The name which should be used for this Network Manager Admin Rule.
		name!: string

		// The priority of the rule. The priority number must be unique for each rule in
		// the collection. The lower the priority number, the higher the priority of
		// the rule.
		priority!: number

		// Which network protocol this Network Manager Admin Rule applies to.
		protocol!: string

		// A list of strings that specify the source port ranges. Specify one or more
		// single port number or port ranges such as `1024-65535`. Use `*` to specify
		// any port.
		source_port_ranges?: [...string]
	})

	#destination: close({
		// The address prefix.
		address_prefix!: string

		// The address prefix type. For more information, see [this
		// document](https://learn.microsoft.com/azure/virtual-network-manager/concept-security-admins#source-and-destination-types).
		address_prefix_type!: string
	})

	#source: close({
		// The address prefix.
		address_prefix!: string

		// The address prefix type. For more information, see [this
		// document](https://learn.microsoft.com/azure/virtual-network-manager/concept-security-admins#source-and-destination-types).
		address_prefix_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
