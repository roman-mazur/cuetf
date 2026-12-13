package res

import "list"

azurerm_snapshot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_snapshot")
	close({
		encryption_settings?: matchN(1, [#encryption_settings, list.MaxItems(1) & [...#encryption_settings]])
		timeouts?:            #timeouts

		// How the snapshot is to be created.
		create_option!: string

		// The ID of the Disk Access which should be used for this Snapshot. This is
		// used in conjunction with setting `network_access_policy` to `AllowPrivate`.
		disk_access_id?: string

		// The size of the Snapshotted Disk in GB.
		disk_size_gb?: number
		id?:           string

		// Whether the Snapshot is incremental.
		incremental_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Snapshot resource.
		name!: string

		// Policy for accessing the disk via network.
		network_access_policy?: string

		// Policy for controlling export on the disk.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A reference to an existing snapshot, when `create_option` is `Copy` or `CopyStart`.
		source_resource_id?: string

		// The URI to a Managed or Unmanaged Disk.
		source_uri?: string

		// The ID of a Storage Account. Used with `source_uri` to allow authorization
		// during import of unmanaged blobs from a different subscription.
		storage_account_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether Trusted Launch is enabled for the Snapshot.
		trusted_launch_enabled?: bool
	})

	#encryption_settings: close({
		disk_encryption_key!: matchN(1, [
			_#defs."/$defs/encryption_settings/$defs/disk_encryption_key",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/encryption_settings/$defs/disk_encryption_key"],
		])
		key_encryption_key?: matchN(1, [
			_#defs."/$defs/encryption_settings/$defs/key_encryption_key",
			list.MaxItems(1) & [..._#defs."/$defs/encryption_settings/$defs/key_encryption_key"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/encryption_settings/$defs/disk_encryption_key": close({
		// The URL to the Key Vault Secret used as the Disk Encryption Key. This can be
		// found as `id` on the `azurerm_key_vault_secret` resource.
		secret_url!: string

		// The ID of the source Key Vault. This can be found as `id` on the `azurerm_key_vault` resource.
		source_vault_id!: string
	})

	_#defs: "/$defs/encryption_settings/$defs/key_encryption_key": close({
		// The URL to the Key Vault Key used as the Key Encryption Key. This can be
		// found as `id` on the `azurerm_key_vault_key` resource.
		key_url!: string

		// The ID of the source Key Vault. This can be found as `id` on the `azurerm_key_vault` resource.
		source_vault_id!: string
	})
}
