package data

azurerm_storage_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_table")
	close({
		timeouts?: #timeouts

		// A mapping of ACLs for this Table.
		acl?: [...close({
			access_policy?: [...close({
				expiry?:      string
				permissions?: string
				start?:       string
			})]
			id?: string
		})]

		// The ID of the Storage Table.
		id?: string

		// The name of the Table.
		name!: string

		// The Resource Manager ID of this Storage Table.
		resource_manager_id?: string

		// The ID of the Storage Account where the Table exists.
		storage_account_id!: string
	})

	#timeouts: close({read?: string})
}
