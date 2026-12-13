package res

import "list"

azurerm_gallery_application_version: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_gallery_application_version")
	close({
		manage_action!: matchN(1, [#manage_action, list.MaxItems(1) & list.MinItems(1) & [...#manage_action]])
		source!:        matchN(1, [#source, list.MaxItems(1) & list.MinItems(1) & [...#source]])
		target_region!: matchN(1, [#target_region, list.MinItems(1) & [...#target_region]])
		timeouts?:      #timeouts

		// The name of the config file on the VM.
		config_file?: string

		// Whether the Gallery Application should report health.
		enable_health_check?: bool

		// The end of life date in RFC3339 format of the Gallery Application Version.
		end_of_life_date?: string

		// Whether the Gallery Application Version should be excluded from the `latest`
		// filter. If set to `true` this Gallery Application Version won't be returned
		// for the `latest` version.
		exclude_from_latest?: bool

		// The ID of the Gallery Application.
		gallery_application_id!: string
		id?:                     string

		// The Azure Region in which to provision the resource.
		location!: string

		// The version name of the Gallery Application Version, such as `1.0.0`.
		name!: string

		// The name of the package file on the VM.
		package_file?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#manage_action: close({
		// The command to install the Gallery Application.
		install!: string

		// The command to remove the Gallery Application.
		remove!: string

		// The command to update the Gallery Application.
		update?: string
	})

	#source: close({
		// The Storage Blob URI of the default configuration.
		default_configuration_link?: string

		// The Storage Blob URI of the source application package.
		media_link!: string
	})

	#target_region: close({
		// Whether this Gallery Application Version should be excluded from the `latest`
		// filter. If set to `true`, this Gallery Application Version won't be returned
		// for the `latest` version.
		exclude_from_latest?: bool

		// The Azure Region in which to provision the resource.
		name!: string

		// The number of replicas of the Gallery Application Version to be created per region.
		regional_replica_count!: number

		// The Storage Account type for the Gallery Application Version.
		storage_account_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
