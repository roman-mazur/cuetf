package res

azurerm_mssql_managed_instance_transparent_data_encryption: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_managed_instance_transparent_data_encryption")
	close({
		timeouts?: #timeouts

		// When enabled, the SQL Managed Instance will continuously check the Key Vault
		// for any new versions of the key being used as the TDE protector. If a new
		// version of the key is detected, the TDE protector on the SQL Managed
		// Instance will be automatically rotated to the latest key version within 60
		// minutes.
		auto_rotation_enabled?: bool
		id?:                    string

		// To use customer managed keys from Azure Key Vault, provide the AKV Key ID. To
		// use service managed keys, omit this field.
		key_vault_key_id?: string

		// The name of the MS SQL Managed Instance.
		managed_instance_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
