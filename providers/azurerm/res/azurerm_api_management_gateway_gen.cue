package res

import "list"

azurerm_api_management_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_gateway")
	close({
		location_data!: matchN(1, [#location_data, list.MaxItems(1) & list.MinItems(1) & [...#location_data]])
		timeouts?:      #timeouts

		// The ID of the API Management Resource in which the gateway will be created.
		api_management_id!: string

		// The description of the API Management Gateway.
		description?: string
		id?:          string

		// The name which should be used for the API Management Gateway.
		name!: string
	})

	#location_data: close({
		// The city or locality where the resource is located.
		city?: string

		// The district, state, or province where the resource is located.
		district?: string

		// A canonical name for the geographic or physical location.
		name!: string

		// The country or region where the resource is located.
		region?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
