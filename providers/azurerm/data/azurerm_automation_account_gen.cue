package data

azurerm_automation_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_automation_account")
	close({
		timeouts?: #timeouts

		// The Primary Access Key for the DSC Endpoint associated with this Automation Account.
		dsc_primary_access_key?: string

		// The Secondary Access Key for the DSC Endpoint associated with this Automation Account.
		dsc_secondary_access_key?: string

		// The DSC Server Endpoint associated with this Automation Account.
		dsc_server_endpoint?: string
		encryption?: [...close({
			key_vault_key_id?:          string
			user_assigned_identity_id?: string
		})]

		// The Endpoint for this Automation Account.
		endpoint?: string

		// The URL of automation hybrid service which is used for hybrid worker
		// on-boarding With this Automation Account.
		hybrid_service_url?: string

		// Whether requests using non-AAD authentication are blocked.
		local_authentication_enabled?: bool
		id?:                           string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the Automation Account.
		name!: string

		// The Primary Access Key for the Automation Account.
		primary_key?: string

		// Whether public network access is allowed for the Automation Account.
		public_network_access_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Secondary Access Key for the Automation Account.
		secondary_key?: string
		private_endpoint_connection?: [...close({
			id?:   string
			name?: string
		})]

		// The SKU of the account.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
