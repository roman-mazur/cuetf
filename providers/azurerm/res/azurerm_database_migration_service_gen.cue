package res

azurerm_database_migration_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_database_migration_service")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the database migration service.
		name!: string

		// The ID of the Network Interface created by Azure for the Database Migration Service.
		network_interface_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU name of the database migration service.
		sku_name!: string

		// The ID of the virtual subnet resource to which the database migration service should be joined.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
