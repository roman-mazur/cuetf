package data

azurerm_private_dns_zone: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_dns_zone")
	close({
		timeouts?: #timeouts
		id?:       string

		// Maximum number of recordsets that can be created in this Private Zone.
		max_number_of_record_sets?: number

		// Maximum number of Virtual Networks that can be linked to this Private Zone.
		max_number_of_virtual_network_links?: number

		// Maximum number of Virtual Networks that can be linked to this Private Zone
		// with registration enabled.
		max_number_of_virtual_network_links_with_registration?: number

		// The name of the Private DNS Zone.
		name!: string

		// The number of recordsets currently in the zone.
		number_of_record_sets?: number

		// The name of the Resource Group where the Private DNS Zone exists. If the name
		// of the Resource Group is not provided, the first Private DNS Zone from the
		// list of Private DNS Zones in your subscription that matches `name` will be
		// returned.
		resource_group_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
