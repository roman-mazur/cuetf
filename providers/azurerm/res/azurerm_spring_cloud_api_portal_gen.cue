package res

import "list"

azurerm_spring_cloud_api_portal: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_api_portal")
	close({
		sso?:      matchN(1, [#sso, list.MaxItems(1) & [...#sso]])
		timeouts?: #timeouts

		// Whether the API try-out feature is enabled. When enabled, users can try out
		// the API by sending requests and viewing responses in API portal.
		api_try_out_enabled?: bool

		// A list of Spring Cloud Gateway.
		gateway_ids?: [...string]

		// Whether to allow only HTTPS.
		https_only_enabled?: bool
		id?:                 string

		// The required instance count of the Spring Cloud API Portal.
		instance_count?: number

		// The name which should be used for this Spring Cloud API Portal.
		name!: string

		// Whether the public network access is enabled.
		public_network_access_enabled?: bool

		// The ID of the Spring Cloud Service.
		spring_cloud_service_id!: string

		// The URL of the API portal.
		url?: string
	})

	#sso: close({
		// The public identifier for the application.
		client_id?: string

		// The secret known only to the application and the authorization server.
		client_secret?: string

		// The URI of Issuer Identifier.
		issuer_uri?: string

		// It defines the specific actions applications can be allowed to do on a user's behalf.
		scope?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
