package data

azurerm_maps_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_maps_account")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Maps Account.
		name!: string

		// The primary key used to authenticate and authorize access to the Maps REST APIs.
		primary_access_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The primary key used to authenticate and authorize access to the Maps REST
		// APIs. The second key is given to provide seamless key regeneration.
		secondary_access_key?: string

		// The SKU of the Azure Maps Account.
		sku_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A unique identifier for the Maps Account.
		x_ms_client_id?: string
	})

	#timeouts: close({read?: string})
}
