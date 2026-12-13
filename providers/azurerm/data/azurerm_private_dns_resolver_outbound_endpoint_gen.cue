package data

azurerm_private_dns_resolver_outbound_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_dns_resolver_outbound_endpoint")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// Name of the Private DNS Resolver Outbound Endpoint.
		name!: string

		// ID of the Private DNS Resolver Outbound Endpoint.
		private_dns_resolver_id!: string

		// The ID of the Subnet that is linked to the Private DNS Resolver Outbound Endpoint.
		subnet_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
