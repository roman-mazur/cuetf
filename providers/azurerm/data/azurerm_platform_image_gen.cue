package data

azurerm_platform_image: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_platform_image")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The Offer associated with the Platform Image.
		offer!: string

		// The Publisher associated with the Platform Image.
		publisher!: string

		// The SKU of the Platform Image.
		sku!: string

		// The version of the Platform Image.
		version?: string
	})

	#timeouts: close({read?: string})
}
