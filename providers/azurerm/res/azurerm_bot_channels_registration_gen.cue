package res

azurerm_bot_channels_registration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channels_registration")
	close({
		timeouts?: #timeouts

		// The CMK Key Vault Key URL to encrypt the Bot Channels Registration with the
		// Customer Managed Encryption Key.
		cmk_key_vault_url?: string

		// The description of the Bot Channels Registration.
		description?: string

		// The Application Insights API Key to associate with the Bot Channels Registration.
		developer_app_insights_api_key?: string

		// The Application Insights Application ID to associate with the Bot Channels Registration.
		developer_app_insights_application_id?: string

		// The Application Insights Key to associate with the Bot Channels Registration.
		developer_app_insights_key?: string

		// The name of the Bot Channels Registration will be displayed as.
		display_name?: string

		// The Bot Channels Registration endpoint.
		endpoint?: string

		// The icon URL to visually identify the Bot Channels Registration.
		icon_url?: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The Microsoft Application ID for the Bot Channels Registration.
		microsoft_app_id!: string

		// The Microsoft Application Tenant ID for the Bot Channels Registration.
		microsoft_app_tenant_id?: string

		// The Microsoft Application Type for the Bot Channels Registration.
		microsoft_app_type!: string

		// The ID of Microsoft Application User Assigned Identity for the Bot Channels Registration.
		microsoft_app_user_assigned_identity_id?: string

		// The name of the Bot Channels Registration.
		name!: string

		// Whether the Bot Channels Registration is in an isolated network.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU of the Bot Channels Registration.
		sku!: string

		// Whether the streaming endpoint is enabled for the Bot Channels Registration.
		streaming_endpoint_enabled?: bool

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
