package res

import "list"

azurerm_logic_app_integration_account_agreement: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_integration_account_agreement")
	close({
		guest_identity!: matchN(1, [#guest_identity, list.MaxItems(1) & list.MinItems(1) & [...#guest_identity]])
		host_identity!:  matchN(1, [#host_identity, list.MaxItems(1) & list.MinItems(1) & [...#host_identity]])
		timeouts?:       #timeouts

		// The type of the Logic App Integration Account Agreement.
		agreement_type!: string

		// The content of the Logic App Integration Account Agreement.
		content!: string

		// The name of the guest Logic App Integration Account Partner.
		guest_partner_name!: string

		// The name of the host Logic App Integration Account Partner.
		host_partner_name!: string
		id?:                string

		// The name of the Logic App Integration Account.
		integration_account_name!: string

		// The metadata of the Logic App Integration Account Agreement.
		metadata?: [string]: string

		// The name which should be used for this Logic App Integration Account Agreement.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#guest_identity: close({
		// The authenticating body that provides unique guest identities to organizations.
		qualifier!: string

		// The value that identifies the documents that your Logic Apps receive.
		value!: string
	})

	#host_identity: close({
		// The authenticating body that provides unique host identities to organizations.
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
