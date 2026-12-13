package data

azurerm_batch_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_batch_account")
	close({
		timeouts?: #timeouts

		// The account endpoint used to interact with the Batch service.
		account_endpoint?: string

		// The `encryption` block that describes the Azure KeyVault key reference used
		// to encrypt data for the Azure Batch Account.
		encryption?: [...close({key_vault_key_id?: string})]
		id?:         string

		// The `key_vault_reference` block that describes the Azure KeyVault reference
		// to use when deploying the Azure Batch Account using the `UserSubscription`
		// pool allocation mode.
		key_vault_reference?: [...close({
			id?:  string
			url?: string
		})]

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Batch Account.
		name!: string

		// The pool allocation mode configured for this Batch Account.
		pool_allocation_mode?: string

		// The Batch Account primary access key.
		primary_access_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Batch Account secondary access key.
		secondary_access_key?: string

		// The ID of the Storage Account used for this Batch Account.
		storage_account_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
