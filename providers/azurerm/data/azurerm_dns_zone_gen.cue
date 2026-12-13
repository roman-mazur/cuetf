package data

azurerm_dns_zone: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dns_zone")
	close({
		timeouts?: #timeouts
		id?:       string

		// Maximum number of Records in the zone.
		max_number_of_record_sets?: number

		// The name of the DNS Zone.
		name!: string

		// A list of values that make up the NS record for the zone.
		name_servers?: [...string]

		// The number of records already in the zone.
		number_of_record_sets?: number

		// The name of the Resource Group where the DNS Zone exists. If the Name of the
		// Resource Group is not provided, the first DNS Zone from the list of DNS
		// Zones in your subscription that matches `name` will be returned.
		resource_group_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
