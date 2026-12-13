package res

import "list"

azurerm_bot_channel_directline: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_directline")
	close({
		site!:     matchN(1, [#site, list.MinItems(1) & [...#site]])
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string

		// The first key for Directline App Service Extension.
		extension_key_1?: string

		// The second key for Directline App Service Extension.
		extension_key_2?: string
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#site: close({
		// Enables/Disables this site.
		enabled?: bool

		// Whether the endpoint parameters are enabled for this site.
		endpoint_parameters_enabled?: bool

		// Enables additional security measures for this site, see [Direct Line enhanced
		// authentication](https://learn.microsoft.com/azure/bot-service/bot-builder-security-enhanced?view=azure-bot-service-4.0).
		// Disabled by default.
		enhanced_authentication_enabled?: bool

		// ID for the site.
		id?: string

		// Primary key for accessing this site.
		key?: string

		// Secondary key for accessing this site.
		key2?: string

		// The name of the site.
		name!: string

		// Whether the storage site is enabled for detailed logging.
		storage_enabled?: bool

		// This field is required when `enhanced_authentication_enabled` is enabled.
		// Determines which origins can establish a Directline conversation for this
		// site.
		trusted_origins?: [...string]

		// Whether the user upload is enabled for this site.
		user_upload_enabled?: bool

		// Enables v1 of the Directline protocol for this site.
		v1_allowed?: bool

		// Enables v3 of the Directline protocol for this site.
		v3_allowed?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
