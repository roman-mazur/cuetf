package res

azurerm_private_dns_resolver_outbound_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_resolver_outbound_endpoint")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Private DNS Resolver Outbound Endpoint.
		name!: string

		// The ID of the Private DNS Resolver Outbound Endpoint.
		private_dns_resolver_id!: string

		// The ID of the Subnet that is linked to the Private DNS Resolver Outbound Endpoint.
		subnet_id!: string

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
