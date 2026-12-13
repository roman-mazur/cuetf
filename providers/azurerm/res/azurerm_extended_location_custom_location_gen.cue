package res

import "list"

azurerm_extended_location_custom_location: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_extended_location_custom_location")
	close({
		authentication?: matchN(1, [#authentication, list.MaxItems(1) & [...#authentication]])
		timeouts?:       #timeouts

		// The list of Cluster Extension IDs.
		cluster_extension_ids!: [...string]

		// The display name of the Custom Location.
		display_name?: string

		// The host resource ID.
		host_resource_id!: string

		// The host type of the Custom Location.
		host_type?: string
		id?:        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Custom Location.
		name!: string

		// The namespace of the Custom Location.
		namespace!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#authentication: close({
		// The type of authentication.
		type?: string

		// The value of authentication.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
