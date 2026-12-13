package data

azurerm_virtual_machine: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_machine")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the Virtual Machine.
		name!: string

		// The power state of the Virtual Machine.
		power_state?: string

		// The Primary Private IP Address assigned to this Virtual Machine.
		private_ip_address?: string

		// A list of Private IP Addresses assigned to this Virtual Machine.
		private_ip_addresses?: [...string]

		// The Primary Public IP Address assigned to this Virtual Machine.
		public_ip_address?: string

		// A list of the Public IP Addresses assigned to this Virtual Machine.
		public_ip_addresses?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
