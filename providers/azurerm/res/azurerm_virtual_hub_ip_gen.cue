package res

azurerm_virtual_hub_ip: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_hub_ip")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Virtual Hub IP.
		name!: string

		// The private IP address of the IP configuration.
		private_ip_address?: string

		// The private IP address allocation method.
		private_ip_allocation_method?: string

		// The ID of the Public IP Address. This option is required since September 1st 2021.
		public_ip_address_id!: string

		// The ID of the Subnet that the IP will reside.
		subnet_id!: string

		// The ID of the Virtual Hub within which this IP configuration should be created.
		virtual_hub_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
