package res

import "list"

azurerm_oracle_exascale_database_storage_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_oracle_exascale_database_storage_vault")
	close({
		high_capacity_database_storage!: matchN(1, [
			#high_capacity_database_storage,
			list.MaxItems(1) & list.MinItems(1) & [...#high_capacity_database_storage],
		])
		timeouts?: #timeouts

		// The size of additional Flash Cache in percentage of High Capacity database storage.
		additional_flash_cache_percentage!: number

		// Exadata Database Storage Vault description.
		description?: string

		// The user-friendly name for the Exadata Database Storage Vault resource. The
		// name does not need to be unique.
		display_name!: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Exadata Database Storage Vault.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The time zone that you want to use for the Exadata Database Storage Vault.
		// For details, see [Time
		// Zones](https://docs.oracle.com/en/cloud/paas/base-database/time-zone/).
		time_zone?: string

		// A set of availability zones to deploy to.
		zones!: [...string]
	})

	#high_capacity_database_storage: close({
		// Available size in gigabytes.
		available_size_in_gb?: number

		// Total capacity in gigabytes.
		total_size_in_gb!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
