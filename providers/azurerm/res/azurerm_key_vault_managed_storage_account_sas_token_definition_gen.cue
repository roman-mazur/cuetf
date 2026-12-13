package res

azurerm_key_vault_managed_storage_account_sas_token_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_managed_storage_account_sas_token_definition")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Managed Storage Account.
		managed_storage_account_id!: string

		// The name which should be used for this SAS Definition.
		name!: string

		// The SAS definition token template signed with an arbitrary key. Tokens
		// created according to the SAS definition will have the same properties as the
		// template, but regenerated with a new validity period.
		sas_template_uri!: string

		// The type of SAS token the SAS definition will create.
		sas_type!: string

		// The ID of the Secret that is created by Managed Storage Account SAS Definition.
		secret_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Validity period of SAS token. Value needs to be in [ISO 8601 duration
		// format](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		validity_period!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
