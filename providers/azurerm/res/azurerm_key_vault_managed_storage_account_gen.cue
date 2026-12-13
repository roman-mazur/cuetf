package res

azurerm_key_vault_managed_storage_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_managed_storage_account")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The name which should be used for this Key Vault Managed Storage Account.
		name!: string

		// Whether Storage Account access key should be regenerated periodically.
		regenerate_key_automatically?: bool

		// How often Storage Account access key should be regenerated. Value needs to be
		// in [ISO 8601 duration
		// format](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		regeneration_period?: string

		// The ID of the Storage Account.
		storage_account_id!: string

		// Which Storage Account access key that is managed by Key Vault.
		storage_account_key!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
