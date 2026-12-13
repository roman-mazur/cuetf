package res

azurerm_bot_service_azure_bot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_service_azure_bot")
	close({
		timeouts?: #timeouts

		// The CMK Key Vault Key URL that will be used to encrypt the Bot with the
		// Customer Managed Encryption Key.
		cmk_key_vault_key_url?: string

		// The Application Insights API Key to associate with this Azure Bot Service.
		developer_app_insights_api_key?: string

		// The resource ID of the Application Insights instance to associate with this Azure Bot Service.
		developer_app_insights_application_id?: string

		// The Application Insight Key to associate with this Azure Bot Service.
		developer_app_insights_key?: string

		// The name that the Azure Bot Service will be displayed as.
		display_name?: string

		// The Azure Bot Service endpoint.
		endpoint?: string

		// The Icon URL of the Azure Bot Service.
		icon_url?: string
		id?:       string

		// Whether local authentication is enabled.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// A list of LUIS App IDs to associate with this Azure Bot Service.
		luis_app_ids?: [...string]

		// The LUIS key to associate with this Azure Bot Service.
		luis_key?: string

		// The Microsoft Application ID for the Azure Bot Service.
		microsoft_app_id!: string

		// The ID of the Microsoft App Managed Identity for this Azure Bot Service.
		microsoft_app_msi_id?: string

		// The Tenant ID of the Microsoft App for this Azure Bot Service.
		microsoft_app_tenant_id?: string

		// The Microsoft App Type for this Azure Bot Service.
		microsoft_app_type!: string

		// The name which should be used for this Azure Bot Service.
		name!: string

		// Whether public network access is enabled.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU of the Azure Bot Service.
		sku!: string

		// Whether the streaming endpoint is enabled for this Azure Bot Service.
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
