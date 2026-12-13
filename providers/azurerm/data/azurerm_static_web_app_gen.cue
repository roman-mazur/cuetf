package data

azurerm_static_web_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_static_web_app")
	close({
		timeouts?: #timeouts

		// The API key of this Static Web App, which is used for later interacting with
		// this Static Web App from other clients, e.g. GitHub Action.
		api_key?: string

		// The map of key-value pairs of App Settings for the Static Web App.
		app_settings?: [string]: string
		basic_auth?: [...close({environments?: string})]

		// Whether changes to the configuration file are permitted.
		configuration_file_changes_enabled?: bool

		// The Azure Region in which the resource exists.
		location?:          string
		default_host_name?: string

		// The name of this Static Web App.
		name!: string
		id?:   string

		// Whether Preview (Staging) environments are enabled.
		preview_environments_enabled?: bool
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// Whether public network access is enabled for the Static Web App.
		public_network_access_enabled?: bool

		// Repository branch of the Static Web App.
		repository_branch?: string

		// Repository URL of the Static Web App.
		repository_url?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU size of the Static Web App.
		sku_size?: string

		// The SKU tier of the Static Web App.
		sku_tier?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
