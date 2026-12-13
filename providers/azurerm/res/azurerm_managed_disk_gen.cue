package res

import "list"

azurerm_managed_disk: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_managed_disk")
	close({
		encryption_settings?: matchN(1, [#encryption_settings, list.MaxItems(1) & [...#encryption_settings]])
		timeouts?:            #timeouts

		// The method to use when creating the Managed Disk. * `ImportSecure` - Securely
		// import a VHD file in to the Managed Disk (VHD specified with `source_uri`).
		// * `Empty` - Create an empty Managed Disk. * `Copy` - Copy an existing
		// Managed Disk or snapshot (specified with `source_resource_id`). *
		// `FromImage` - Copy a Platform Image (specified with `image_reference_id`) *
		// `Restore` - Set by Azure Backup or Site Recovery on a restored disk
		// (specified with `source_resource_id`). * `Upload` - Upload a VHD disk with
		// the help of SAS URL (to be used with `upload_size_bytes`).
		create_option!: string

		// The ID of the Disk Access resource for using Private Endpoints on disks.
		disk_access_id?: string

		// The ID of a Disk Encryption Set which should be used to encrypt this Managed Disk.
		disk_encryption_set_id?: string

		// The number of IOPS allowed across all VMs mounting the shared disk as
		// read-only; only settable for UltraSSD disks and PremiumV2 disks with shared
		// disk enabled. One operation can transfer between 4k and 256k bytes.
		disk_iops_read_only?: number

		// The number of IOPS allowed for this disk; only settable for UltraSSD disks
		// and PremiumV2 disks. One operation can transfer between 4k and 256k bytes.
		disk_iops_read_write?: number

		// The bandwidth allowed across all VMs mounting the shared disk as read-only;
		// only settable for UltraSSD disks and PremiumV2 disks with shared disk
		// enabled. MBps means millions of bytes per second.
		disk_mbps_read_only?: number

		// The bandwidth allowed for this disk; only settable for UltraSSD disks and
		// PremiumV2 disks. MBps means millions of bytes per second.
		disk_mbps_read_write?: number

		// (Optional, Required for a new Managed Disk) Specifies the size of the Managed
		// Disk to create in gigabytes. If `create_option` is `Copy` or `FromImage`,
		// then the value must be equal to or greater than the source's size. The size
		// can only be increased.
		disk_size_gb?: number

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// ID of a Gallery Image Version to copy when `create_option` is `FromImage`.
		// This field cannot be specified if image_reference_id is specified.
		gallery_image_reference_id?: string

		// The HyperV Generation of the Disk when the source of an `Import` or `Copy`
		// operation targets a source that contains an operating system. For
		// `ImportSecure` it must be set to `V2`.
		hyper_v_generation?: string
		id?:                 string

		// ID of an existing platform/marketplace disk image to copy when
		// `create_option` is `FromImage`. This field cannot be specified if
		// gallery_image_reference_id is specified.
		image_reference_id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// Logical Sector Size.
		logical_sector_size?: number

		// The maximum number of VMs that can attach to the disk at the same time. Value
		// greater than one indicates a disk that can be mounted on multiple VMs at the
		// same time.
		max_shares?: number

		// The name of the Managed Disk.
		name!: string

		// Policy for accessing the disk via network.
		network_access_policy?: string

		// Whether On-Demand Bursting is enabled for the Managed Disk.
		on_demand_bursting_enabled?: bool

		// Whether this Managed Disk should be optimized for frequent disk attachments
		// (where a disk is attached/detached more than 5 times in a day).
		optimized_frequent_attach_enabled?: bool

		// A value when the source of an `Import`, `ImportSecure` or `Copy` operation
		// targets a source that contains an operating system.
		os_type?: string

		// Whether Performance Plus is enabled for this Managed Disk.
		performance_plus_enabled?: bool

		// Whether it is allowed to access the disk via public network.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Disk Encryption Set which should be used to Encrypt this OS
		// Disk when the Virtual Machine is a Confidential VM.
		secure_vm_disk_encryption_set_id?: string

		// Security Type of the Managed Disk when it is used for a Confidential VM.
		security_type?: string

		// The ID of an existing Managed Disk or Snapshot to copy when `create_option`
		// is `Copy` or the recovery point to restore when `create_option` is
		// `Restore`.
		source_resource_id?: string

		// URI to a valid VHD file to be used when `create_option` is `Import` or `ImportSecure`.
		source_uri?: string

		// The ID of the Storage Account where the `source_uri` is located.
		storage_account_id?: string

		// The type of storage to use for the Managed Disk.
		storage_account_type!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The disk performance tier to use. This feature is currently supported only for premium SSDs.
		tier?: string

		// Whether Trusted Launch is enabled for the Managed Disk.
		trusted_launch_enabled?: bool

		// The size of the Managed Disk to create in bytes. Source disk size could be
		// calculated with `ls -l` or `wc -c`. More information can be found at [Copy a
		// Managed
		// Disk](https://learn.microsoft.com/azure/virtual-machines/linux/disks-upload-vhd-to-managed-disk-cli#copy-a-managed-disk).
		upload_size_bytes?: number

		// The availability zone to deploy to.
		zone?: string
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
