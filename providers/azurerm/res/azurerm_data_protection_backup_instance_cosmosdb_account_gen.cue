package res

azurerm_data_protection_backup_instance_cosmosdb_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_instance_cosmosdb_account")
	close({
		timeouts?: #timeouts

		// The ID of the CosmosDB Account.
		cosmosdb_account_id!: string

		// The ID of the Backup Policy.
		data_protection_backup_policy_cosmosdb_account_id!: string

		// The ID of the Data Protection Backup Vault.
		data_protection_backup_vault_id!: string
		id?:                              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Data Protection Backup Instance for the Cosmos DB Database Account.
		name!: string

		// The protection state of the Cosmos DB Database Account.
		protection_state?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
