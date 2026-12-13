package res

azurerm_bot_web_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_web_app")
	close({
		timeouts?: #timeouts

		// The Application Insights API Key to associate with the Web App Bot.
		developer_app_insights_api_key?: string

		// The Application Insights Application ID to associate with the Web App Bot.
		developer_app_insights_application_id?: string

		// The Application Insights Key to associate with the Web App Bot.
		developer_app_insights_key?: string

		// The name of the Web App Bot will be displayed as.
		display_name?: string

		// The Web App Bot endpoint.
		endpoint?: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// A list of LUIS App IDs to associate with the Web App Bot.
		luis_app_ids?: [...string]

		// The LUIS key to associate with the Web App Bot.
		luis_key?: string

		// The Microsoft Application ID for the Web App Bot.
		microsoft_app_id!: string

		// The Microsoft Application Tenant ID for the Bot Channels Registration.
		microsoft_app_tenant_id?: string

		// The Microsoft Application Type for the Bot Channels Registration.
		microsoft_app_type!: string

		// The ID of Microsoft Application User Assigned Identity for the Bot Channels Registration.
		microsoft_app_user_assigned_identity_id?: string

		// The name of the Web App Bot.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU of the Web App Bot.
		sku!: string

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
