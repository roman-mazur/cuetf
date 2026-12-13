package data

azurerm_lb: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_lb")
	close({
		timeouts?: #timeouts
		frontend_ip_configuration?: [...close({
			id?:                            string
			name?:                          string
			private_ip_address?:            string
			private_ip_address_allocation?: string
			private_ip_address_version?:    string
			public_ip_address_id?:          string
			subnet_id?:                     string
			zones?:                         [...string]
		})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Load Balancer.
		name!: string

		// The first private IP address assigned to the load balancer in
		// `frontend_ip_configuration` blocks, if any.
		private_ip_address?: string

		// The list of private IP address assigned to the load balancer in
		// `frontend_ip_configuration` blocks, if any.
		private_ip_addresses?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU of the Load Balancer.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
