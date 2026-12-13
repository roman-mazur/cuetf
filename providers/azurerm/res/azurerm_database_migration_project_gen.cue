package res

azurerm_database_migration_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_database_migration_project")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the database migration project.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Name of the database migration service where resource belongs to.
		service_name!: string

		// The platform type of the migration source.
		source_platform!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The platform type of the migration target.
		target_platform!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
