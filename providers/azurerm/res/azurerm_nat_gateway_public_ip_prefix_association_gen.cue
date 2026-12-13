package res

azurerm_nat_gateway_public_ip_prefix_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_nat_gateway_public_ip_prefix_association")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the NAT Gateway.
		nat_gateway_id!: string

		// The ID of the Public IP Prefix which this NAT Gateway should be connected to.
		public_ip_prefix_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
