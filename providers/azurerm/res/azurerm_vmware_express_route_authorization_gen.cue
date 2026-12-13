package res

azurerm_vmware_express_route_authorization: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vmware_express_route_authorization")
	close({
		timeouts?: #timeouts

		// The ID of the Azure VMware Solution ExpressRoute Circuit Authorization.
		express_route_authorization_id?: string

		// The key of the Azure VMware Solution ExpressRoute Circuit Authorization.
		express_route_authorization_key?: string
		id?:                              string

		// The name which should be used for this Azure VMware Solution ExpressRoute Circuit Authorization.
		name!: string

		// The ID of the Azure VMware Solution Private Cloud in which to create this
		// Azure VMware Solution ExpressRoute Circuit Authorization.
		private_cloud_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
