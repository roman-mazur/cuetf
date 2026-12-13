package data

azurerm_storage_share: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_share")
	close({
		acl?:      matchN(1, [#acl, [...#acl]])
		timeouts?: #timeouts
		id?:       string

		// A mapping of metadata to assign to this resource.
		metadata?: [string]: string

		// The name of the share.
		name!: string

		// The quota of the File Share in GB.
		quota?: number

		// The ID that is supposed to be used as the `scope` of an
		// `azurerm_role_assignment` for this File Share.
		rbac_scope_id?: string

		// The ID of the Storage Account in which the share exists.
		storage_account_id!: string
	})

	#acl: close({
		access_policy?: [...close({
			expiry?:      string
			permissions?: string
			start?:       string
		})]

		// The ID which should be used for this Shared Identifier.
		id?: string
	})

	#timeouts: close({read?: string})
}
