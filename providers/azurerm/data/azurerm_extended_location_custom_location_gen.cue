package data

azurerm_extended_location_custom_location: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_extended_location_custom_location")
	close({
		timeouts?: #timeouts
		authentication?: [...close({
			type?:  string
			value?: string
		})]

		// The list of Cluster Extension IDs.
		cluster_extension_ids?: [...string]

		// The display name of the Custom Location.
		display_name?: string

		// The host resource ID.
		host_resource_id?: string

		// The host type of the Custom Location.
		host_type?: string

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Custom Location.
		name!: string

		// The namespace of the Custom Location.
		namespace?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
