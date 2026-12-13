package res

azurerm_storage_data_lake_gen2_filesystem: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_data_lake_gen2_filesystem")
	close({
		ace?:                      matchN(1, [#ace, [...#ace]])
		timeouts?:                 #timeouts
		default_encryption_scope?: string

		// The Object ID of the Azure Active Directory Group to make the owning group of
		// the root path (i.e. `/`).
		group?: string

		// The name of the Data Lake Gen2 File System which should be created within the Storage Account.
		name!: string
		id?:   string

		// The Object ID of the Azure Active Directory User to make the owning user of
		// the root path (i.e. `/`).
		owner?: string

		// A mapping of metadata to assign to this resource.
		properties?: [string]: string

		// The ID of the Storage Account in which the Data Lake Gen2 File System should exist.
		storage_account_id!: string
	})

	#ace: close({
		// The Object ID of the Azure Active Directory User or Group that the entry
		// relates to. Only valid for `user` or `group` entries.
		id?: string

		// The permissions for the entry in `rwx` form. For example, `rwx` gives full
		// permissions but `r--` only gives read permissions.
		permissions!: string

		// Whether the ACE represents an `access` entry or a `default` entry.
		scope?: string

		// The type of entry.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
