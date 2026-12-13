package res

azurerm_trusted_signing_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_trusted_signing_account")
	close({
		timeouts?: #timeouts

		// The URI of the Artifact Signing Account which is used during signing files.
		account_uri?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Artifact Signing Account.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU name of this Artifact Signing Account.
		sku_name!: string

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
