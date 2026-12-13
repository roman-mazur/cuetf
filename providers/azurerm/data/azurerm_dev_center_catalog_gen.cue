package data

azurerm_dev_center_catalog: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dev_center_catalog")
	close({
		timeouts?: #timeouts
		catalog_adogit?: [...close({
			branch?:            string
			key_vault_key_url?: string
			path?:              string
			uri?:               string
		})]

		// The ID of the Dev Center.
		dev_center_id!: string
		catalog_github?: [...close({
			branch?:            string
			key_vault_key_url?: string
			path?:              string
			uri?:               string
		})]

		// The name of this Dev Center Catalog.
		name!: string
		id?:   string
	})

	#timeouts: close({read?: string})
}
