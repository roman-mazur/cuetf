package res

import "list"

azurerm_static_web_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_static_web_app")
	close({
		basic_auth?: matchN(1, [#basic_auth, list.MaxItems(1) & [...#basic_auth]])
		identity?:   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:   #timeouts

		// The API key of this Static Web App, which is used for later interacting with
		// this Static Web App from other clients, e.g. GitHub Action.
		api_key?: string

		// A key-value pair of App Settings.
		app_settings?: [string]: string

		// Whether changes to the configuration file should be permitted.
		configuration_file_changes_enabled?: bool
		default_host_name?:                  string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name which should be used for this Static Web App.
		name!: string

		// Whether Preview (Staging) environments are enabled.
		preview_environments_enabled?: bool

		// Whether public network access should be enabled for the Static Web App.
		public_network_access_enabled?: bool

		// Repository branch to use for the Static Web App.
		repository_branch?: string

		// Repository Token with `admin` privileges to use for the Static Web App.
		repository_token?: string

		// Repository URL to use for the Static Web App.
		repository_url?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU size of the Static Web App.
		sku_size?: string

		// The SKU tier of the Static Web App.
		sku_tier?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#basic_auth: close({
		// The Environment types to use the Basic Auth for access.
		environments!: string

		// The password for the basic authentication access.
		password!: string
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
