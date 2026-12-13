package data

azurerm_oracle_database_system_versions: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_database_system_versions")
	close({
		timeouts?: #timeouts

		// Whether to filter the results to the set of Oracle Database versions that are
		// supported for the database software images.
		database_software_image_supported?: bool

		// If provided, filters the results to the set of database versions which are
		// supported for the given shape.
		database_system_shape?: string
		id?:                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// If provided, filters the results to the set of database versions which are
		// supported for the given shape family.
		shape_family?: string

		// The database system storage management option. Used to list database versions
		// available for that storage manager.
		storage_management?: string

		// Whether to filter the results to the set of database versions which are supported for upgrade.
		upgrade_supported?: bool

		// A list of available Oracle Database versions and their properties.
		versions?: [...close({
			latest_version?:               bool
			name?:                         string
			pluggable_database_supported?: bool
			version?:                      string
		})]
	})

	#timeouts: close({read?: string})
}
