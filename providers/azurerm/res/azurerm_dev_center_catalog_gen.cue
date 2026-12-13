package res

import "list"

azurerm_dev_center_catalog: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_catalog")
	close({
		catalog_adogit?: matchN(1, [#catalog_adogit, list.MaxItems(1) & [...#catalog_adogit]])
		catalog_github?: matchN(1, [#catalog_github, list.MaxItems(1) & [...#catalog_github]])
		timeouts?:       #timeouts

		// The Dev Center ID within which this Dev Center Catalog should exist.
		dev_center_id!: string
		id?:            string

		// The name of this Dev Center Catalog.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#catalog_adogit: close({
		// The Git branch of the Dev Center Catalog.
		branch!: string

		// A reference to the Key Vault Secret containing a security token to
		// authenticate to a Git repository.
		key_vault_key_url!: string

		// The folder where the catalog items can be found inside the repository.
		path!: string

		// The Git URI of the Dev Center Catalog.
		uri!: string
	})

	#catalog_github: close({
		// The Git branch of the Dev Center Catalog.
		branch!: string

		// A reference to the Key Vault Secret containing a security token to
		// authenticate to a Git repository.
		key_vault_key_url!: string

		// The folder where the catalog items can be found inside the repository.
		path!: string

		// The Git URI of the Dev Center Catalog.
		uri!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
