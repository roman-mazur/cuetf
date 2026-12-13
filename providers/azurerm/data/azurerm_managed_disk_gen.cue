package data

azurerm_managed_disk: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_managed_disk")
	close({
		timeouts?:      #timeouts
		create_option?: string

		// The ID of the Disk Access resource for using Private Endpoints on disks.
		disk_access_id?: string

		// The ID of the Disk Encryption Set used to encrypt this Managed Disk.
		disk_encryption_set_id?: string

		// The number of IOPS allowed for this disk, where one operation can transfer
		// between 4k and 256k bytes.
		disk_iops_read_write?: number

		// The bandwidth allowed for this disk.
		disk_mbps_read_write?: number

		// The size of the Managed Disk in gigabytes.
		disk_size_gb?: number

		// The ID of the source image used for creating this Managed Disk.
		image_reference_id?: string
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

		// The Azure location of the Managed Disk.
		location?: string
		id?:       string

		// The name of the Managed Disk.
		name!: string

		// Policy for accessing the disk via network.
		network_access_policy?: string

		// The operating system used for this Managed Disk.
		os_type?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The ID of an existing Managed Disk which this Disk was created from.
		source_resource_id?: string

		// The Source URI for this Managed Disk.
		source_uri?: string

		// The ID of the Storage Account where the `source_uri` is located.
		storage_account_id?: string

		// The Storage Account type for the Managed Disk.
		storage_account_type?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
