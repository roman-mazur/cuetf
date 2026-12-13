package data

azurerm_database_migration_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_database_migration_service")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the database migration service.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU name of database migration service.
		sku_name?: string

		// The ID of the virtual subnet resource to which the database migration service exists.
		subnet_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
