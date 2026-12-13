package res

import "list"

azurerm_spring_cloud_dev_tool_portal: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_dev_tool_portal")
	close({
		sso?:      matchN(1, [#sso, list.MaxItems(1) & [...#sso]])
		timeouts?: #timeouts

		// Whether the Accelerator plugin should be enabled.
		application_accelerator_enabled?: bool

		// Whether the Application Live View should be enabled.
		application_live_view_enabled?: bool
		id?:                            string

		// The name which should be used for this Spring Cloud Dev Tool Portal.
		name!: string

		// Whether public network access is enabled.
		public_network_access_enabled?: bool

		// The ID of the Spring Cloud Service.
		spring_cloud_service_id!: string
	})

	#sso: close({
		// The public identifier for the application.
		client_id?: string

		// The secret known only to the application and the authorization server.
		client_secret?: string

		// The URI of a JSON file with generic OIDC provider configuration.
		metadata_url?: string

		// A list of specific actions applications can be allowed to do on a user's behalf.
		scope?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
