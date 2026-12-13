package data

azurerm_public_ips: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_public_ips")
	close({
		timeouts?: #timeouts

		// The Allocation Type for the Public IP Address.
		allocation_type?: string

		// Filter to include IP Addresses which are attached to a device, such as a
		// VM/LB (`Attached`) or unattached (`Unattached`).
		attachment_status?: string
		id?:                string

		// A prefix match used for the IP Addresses `name` field, case sensitive.
		name_prefix?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		public_ips?: [...close({
			domain_name_label?: string
			fqdn?:              string
			id?:                string
			ip_address?:        string
			name?:              string
		})]
	})

	#timeouts: close({read?: string})
}
