package res

import "list"

azurerm_logic_app_integration_account_partner: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_integration_account_partner")
	close({
		business_identity!: matchN(1, [#business_identity, list.MinItems(1) & [...#business_identity]])
		timeouts?:          #timeouts
		id?:                string

		// The name of the Logic App Integration Account.
		integration_account_name!: string

		// A JSON mapping of any Metadata for this Logic App Integration Account Partner.
		metadata?: string

		// The name which should be used for this Logic App Integration Account Partner.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#business_identity: close({
		// The authenticating body that provides unique business identities to organizations.
		qualifier!: string

		// The value that identifies the documents that your Logic Apps receive.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
