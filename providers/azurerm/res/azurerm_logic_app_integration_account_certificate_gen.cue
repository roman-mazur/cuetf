package res

import "list"

azurerm_logic_app_integration_account_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_integration_account_certificate")
	close({
		key_vault_key?: matchN(1, [#key_vault_key, list.MaxItems(1) & [...#key_vault_key]])
		timeouts?:      #timeouts
		id?:            string

		// The name of the Logic App Integration Account.
		integration_account_name!: string

		// A JSON mapping of any Metadata for this Logic App Integration Account Certificate.
		metadata?: string

		// The name which should be used for this Logic App Integration Account Certificate.
		name!: string

		// The public certificate for the Logic App Integration Account Certificate.
		public_certificate?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#key_vault_key: close({
		// The name of Key Vault Key.
		key_name!: string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The version of Key Vault Key.
		key_version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
