package data

azurerm_snapshot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_snapshot")
	close({
		timeouts?:        #timeouts
		creation_option?: string

		// The size of the Snapshotted Disk in GB.
		disk_size_gb?: number

		// The name of the Snapshot.
		name!: string
		encryption_settings?: [...close({
			disk_encryption_key?: [...close({
				secret_url?:      string
				source_vault_id?: string
			})]
			enabled?: bool
			key_encryption_key?: [...close({
				key_url?:         string
				source_vault_id?: string
			})]
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		id?:                  string

		// The reference to an existing snapshot.
		source_resource_id?: string

		// The URI to a Managed or Unmanaged Disk.
		source_uri?: string
		os_type?:    string

		// The ID of a Storage Account.
		storage_account_id?: string

		// Whether Trusted Launch is enabled for the Snapshot.
		trusted_launch_enabled?: bool
		time_created?:           string
	})

	#timeouts: close({read?: string})
}
