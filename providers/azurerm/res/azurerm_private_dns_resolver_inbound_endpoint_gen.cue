package res

import "list"

azurerm_private_dns_resolver_inbound_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_resolver_inbound_endpoint")
	close({
		ip_configurations!: matchN(1, [
			#ip_configurations,
			list.MaxItems(1) & list.MinItems(1) & [...#ip_configurations],
		])
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Private DNS Resolver Inbound Endpoint.
		name!: string

		// The ID of the Private DNS Resolver Inbound Endpoint.
		private_dns_resolver_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#ip_configurations: close({
		// Private IP address of the IP configuration.
		private_ip_address?: string

		// Private IP address allocation method.
		private_ip_allocation_method?: string

		// The subnet ID of the IP configuration.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
