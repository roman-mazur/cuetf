package res

azurerm_storage_share: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_share")
	close({
		acl?:      matchN(1, [#acl, [...#acl]])
		timeouts?: #timeouts

		// The access tier of the File Share.
		access_tier?: string

		// The protocol used for the share. The `SMB` indicates the share can be
		// accessed by SMBv3.0, SMBv2.1 and REST. The `NFS` indicates the share can be
		// accessed by NFSv4.1.
		enabled_protocol?: string
		id?:               string

		// A mapping of metadata to assign to this resource.
		metadata?: [string]: string

		// The name of the share.
		name!: string

		// The maximum size of the share, in gigabytes.
		quota!: number

		// The ID that is supposed to be used as the `scope` of an
		// `azurerm_role_assignment` for this File Share.
		rbac_scope_id?: string

		// The ID of the Storage Account in which to create the share.
		storage_account_id!: string

		// The URL of the File Share.
		url?: string
	})

	#acl: close({
		access_policy?: matchN(1, [
			_#defs."/$defs/acl/$defs/access_policy",
			[..._#defs."/$defs/acl/$defs/access_policy"],
		])

		// The ID which should be used for this Shared Identifier.
		id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/acl/$defs/access_policy": close({
		// The time at which this Access Policy should be valid until, in RFC3339 format.
		expiry?: string

		// The permissions which should be associated with this Shared Identifier.
		permissions!: string

		// The time at which this Access Policy should be valid from, in RFC3339 format.
		start?: string
	})
}
