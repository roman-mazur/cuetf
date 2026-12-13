package res

azurerm_route: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_route")
	close({
		timeouts?: #timeouts

		// The destination to which the route applies. Can be CIDR (such as
		// `10.1.0.0/16`) or [Azure Service
		// Tag](https://learn.microsoft.com/azure/virtual-network/service-tags-overview)
		// (such as `ApiManagement`, `AzureBackup` or `AzureMonitor`) format.
		address_prefix!: string
		id?:             string

		// The name of the route.
		name!: string

		// Contains the IP address packets should be forwarded to. Next hop values are
		// only allowed in routes where the next hop type is `VirtualAppliance`.
		next_hop_in_ip_address?: string

		// The type of Azure hop the packet should be sent to.
		next_hop_type!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Route Table within which create the route.
		route_table_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
