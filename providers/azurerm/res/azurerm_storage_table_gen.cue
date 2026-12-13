package res

azurerm_storage_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_table")
	close({
		acl?:      matchN(1, [#acl, [...#acl]])
		timeouts?: #timeouts
		id?:       string

		// The name of the Storage Table. Only Alphanumeric characters allowed, starting with a letter.
		name!: string

		// The Resource Manager ID of this Storage Table.
		resource_manager_id?: string

		// The ID of the Storage Account in which to create the Storage Table.
		storage_account_id!: string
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
		// The ISO8061 UTC time at which this Access Policy should be valid until.
		expiry!: string

		// The permissions which should associated with this Shared Identifier.
		permissions!: string

		// The ISO8061 UTC time at which this Access Policy should be valid from.
		start!: string
	})
}
