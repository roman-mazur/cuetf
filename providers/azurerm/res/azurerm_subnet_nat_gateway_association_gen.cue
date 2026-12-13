package res

azurerm_subnet_nat_gateway_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_subnet_nat_gateway_association")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the NAT Gateway which should be associated with the Subnet.
		nat_gateway_id!: string

		// The ID of the Subnet.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
