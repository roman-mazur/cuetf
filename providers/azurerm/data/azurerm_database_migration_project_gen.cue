package data

azurerm_database_migration_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_database_migration_project")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// Name of the database migration project.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Name of the database migration service where resource belongs to.
		service_name!: string

		// The platform type of the migration source.
		source_platform?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The platform type of the migration target.
		target_platform?: string
	})

	#timeouts: close({read?: string})
}
