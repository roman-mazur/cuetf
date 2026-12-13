package data

azurerm_trusted_signing_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_trusted_signing_account")
	close({
		timeouts?: #timeouts

		// The URI of the Artifact Signing Account.
		account_uri?: string
		id?:          string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Artifact Signing Account.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU name of the Artifact Signing Account.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
