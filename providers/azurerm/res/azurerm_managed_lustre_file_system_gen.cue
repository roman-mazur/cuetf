package res

import "list"

azurerm_managed_lustre_file_system: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_managed_lustre_file_system")
	close({
		encryption_key?: matchN(1, [#encryption_key, list.MaxItems(1) & [...#encryption_key]])
		hsm_setting?:    matchN(1, [#hsm_setting, list.MaxItems(1) & [...#hsm_setting]])
		identity?:       matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		maintenance_window!: matchN(1, [
			#maintenance_window,
			list.MaxItems(1) & list.MinItems(1) & [...#maintenance_window],
		])
		root_squash?: matchN(1, [#root_squash, list.MaxItems(1) & [...#root_squash]])
		timeouts?:    #timeouts
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// IP Address of Managed Lustre File System Services.
		mgs_address?: string

		// The name which should be used for this Azure Managed Lustre File System.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU name for the Azure Managed Lustre File System.
		sku_name!: string

		// The size of the Azure Managed Lustre File System in TiB. For more information on the.
		storage_capacity_in_tb!: number

		// The resource ID of the Subnet that is used for managing the Azure Managed
		// Lustre File System and for client-facing operations. This subnet should have
		// at least a /24 subnet mask within the Virtual Network's address space.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A set of availability zones to deploy to.
		zones!: [...string]
	})

	#encryption_key: close({
		// The URL to the Key Vault Key used as the Encryption Key. This can be found as
		// `id` on the `azurerm_key_vault_key` resource.
		key_url!: string

		// The ID of the source Key Vault. This can be found as `id` on the `azurerm_key_vault` resource.
		source_vault_id!: string
	})

	#hsm_setting: close({
		// The resource ID of the Storage Container that is used for hydrating the
		// namespace and archiving from the namespace.
		container_id!: string

		// The import prefix for the Azure Managed Lustre File System. Only blobs in the
		// non-logging container that start with this path/prefix get hydrated into the
		// cluster namespace.
		import_prefix?: string

		// The resource ID of the Storage Container that is used for logging events and errors.
		logging_container_id!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#maintenance_window: close({
		// The day of the week on which the maintenance window will occur.
		day_of_week!: string

		// The time of day (in UTC) to start the maintenance window.
		time_of_day_in_utc!: string
	})

	#root_squash: close({
		// Squash mode of the AML file system.
		mode!: string

		// NID IP Address list(s) to be added to the TrustedSystems, separated by semicolons.
		no_squash_nids!: string

		// The GID to be used for the root squash.
		squash_gid?: number

		// The UID to be used for the root squash.
		squash_uid?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
