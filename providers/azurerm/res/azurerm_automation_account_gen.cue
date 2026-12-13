package res

import "list"

azurerm_automation_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_account")
	close({
		encryption?: matchN(1, [#encryption, [...#encryption]])
		identity?:   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:   #timeouts

		// The Primary Access Key for the DSC Endpoint associated with this Automation Account.
		dsc_primary_access_key?: string

		// The Secondary Access Key for the DSC Endpoint associated with this Automation Account.
		dsc_secondary_access_key?: string

		// The DSC Server Endpoint associated with this Automation Account.
		dsc_server_endpoint?: string

		// The URL of automation hybrid service which is used for hybrid worker
		// on-boarding With this Automation Account.
		hybrid_service_url?: string
		id?:                 string

		// Whether requests using non-AAD authentication are blocked.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Automation Account.
		name!: string

		// Whether public network access is allowed for the Automation Account.
		public_network_access_enabled?: bool
		private_endpoint_connection?: [...close({
			id?:   string
			name?: string
		})]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU of the account.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#encryption: close({
		// The ID of the Key Vault Key which should be used to Encrypt the data in this Automation Account.
		key_vault_key_id!: string

		// The User Assigned Managed Identity ID to be used for accessing the Customer
		// Managed Key for encryption.
		user_assigned_identity_id?: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
