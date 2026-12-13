package data

azurerm_oracle_exascale_database_storage_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_exascale_database_storage_vault")
	close({
		timeouts?: #timeouts

		// The size of additional Flash Cache in percentage of High Capacity database storage.
		additional_flash_cache_percentage?: number

		// Exadata Database Storage Vault description.
		description?: string

		// The user-friendly name for the Exadata Database Storage Vault.
		display_name?: string
		high_capacity_database_storage?: [...close({
			available_size_in_gb?: number
			total_size_in_gb?:     number
		})]

		// Additional information about the current lifecycle state.
		lifecycle_details?: string
		id?:                string

		// Exadata Database Storage Vault lifecycle state enum.
		lifecycle_state?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Exadata Database Storage Vault.
		name!: string

		// The URL of the resource in the OCI console.
		oci_url?: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the Exadata Database Storage Vault.
		ocid?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The time zone of the Exadata Database Storage Vault.
		time_zone?: string

		// The number of Exadata Virtual Machine clusters used the Exadata Database Storage Vault.
		virtual_machine_cluster_count?: number

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
