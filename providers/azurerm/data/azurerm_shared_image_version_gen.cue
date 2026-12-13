package data

azurerm_shared_image_version: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_shared_image_version")
	close({
		timeouts?: #timeouts

		// Whether this Image Version is excluded from the `latest` filter.
		exclude_from_latest?: bool

		// The name of the Shared Image Gallery in which the Shared Image exists.
		gallery_name!: string
		id?:           string

		// The name of the Shared Image in which this Version exists.
		image_name!: string

		// The Azure Region in which the resource exists.
		location?: string

		// The ID of the Managed Image which was the source of this Shared Image Version.
		managed_image_id?: string

		// The name of the Image Version.
		name!: string

		// The size of the OS disk snapshot (in Gigabytes) which was the source of this
		// Shared Image Version.
		os_disk_image_size_gb?: number

		// The ID of the OS disk snapshot which was the source of this Shared Image Version.
		os_disk_snapshot_id?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Sort available versions taking SemVer versioning scheme into account.
		sort_versions_by_semver?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		target_region?: [...close({
			name?:                   string
			regional_replica_count?: number
			storage_account_type?:   string
		})]
	})

	#timeouts: close({read?: string})
}
