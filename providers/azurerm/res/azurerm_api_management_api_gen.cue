package res

import "list"

azurerm_api_management_api: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api")
	close({
		contact?:               matchN(1, [#contact, list.MaxItems(1) & [...#contact]])
		import?:                matchN(1, [#import, list.MaxItems(1) & [...#import]])
		license?:               matchN(1, [#license, list.MaxItems(1) & [...#license]])
		oauth2_authorization?:  matchN(1, [#oauth2_authorization, list.MaxItems(1) & [...#oauth2_authorization]])
		openid_authentication?: matchN(1, [#openid_authentication, list.MaxItems(1) & [...#openid_authentication]])
		subscription_key_parameter_names?: matchN(1, [
			#subscription_key_parameter_names,
			list.MaxItems(1) & [...#subscription_key_parameter_names],
		])
		timeouts?:            #timeouts
		api_management_name!: string

		// Type of API.
		api_type?: string

		// A description of the API Management API, which may include HTML formatting tags.
		description?: string

		// The display name of the API.
		display_name?: string

		// Whether this is the current API Revision.
		is_current?: bool
		id?:         string

		// Whether this API Revision is online/accessible via the Gateway.
		is_online?: bool

		// The name of the API Management API.
		name!: string

		// The Path for this API Management API, which is a relative URL which uniquely
		// identifies this API and all of its resource paths within the API Management
		// Service.
		path?: string

		// A list of protocols the operations in this API can be invoked.
		protocols?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Revision which used for this API.
		revision!: string

		// The description of the API Revision of the API Management API.
		revision_description?: string

		// Absolute URL of the backend service implementing this API.
		service_url?: string

		// The API ID of the source API, which could be in format
		// `azurerm_api_management_api.example.id` or in format
		// `azurerm_api_management_api.example.id;rev=1`.
		source_api_id?: string

		// Whether this API should require a subscription key.
		subscription_required?: bool

		// Absolute URL of the Terms of Service for the API.
		terms_of_service_url?: string

		// The Version number of this API, if this API is versioned.
		version?: string

		// The description of the API Version of the API Management API.
		version_description?: string

		// The ID of the Version Set which this API is associated with.
		version_set_id?: string
	})

	#contact: close({
		// The email address of the contact person/organization.
		email?: string

		// The name of the contact person/organization.
		name?: string

		// Absolute URL of the contact information.
		url?: string
	})

	#import: close({
		wsdl_selector?: matchN(1, [
			_#defs."/$defs/import/$defs/wsdl_selector",
			list.MaxItems(1) & [..._#defs."/$defs/import/$defs/wsdl_selector"],
		])

		// The format of the content from which the API Definition should be imported.
		content_format!: string

		// The Content from which the API Definition should be imported. When a
		// `content_format` of `*-link-*` is specified this must be a URL, otherwise
		// this must be defined inline. The URL must be accessible and return a valid
		// document; otherwise, deployment may fail.
		content_value!: string
	})

	#license: close({
		// The name of the license.
		name?: string

		// Absolute URL of the license.
		url?: string
	})

	#oauth2_authorization: close({
		// OAuth authorization server identifier. The name of an [OAuth2 Authorization
		// Server](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_authorization_server).
		authorization_server_name!: string

		// Operations scope.
		scope?: string
	})

	#openid_authentication: close({
		// How to send token to the server. A list of zero or more methods.
		bearer_token_sending_methods?: [...string]

		// OpenID Connect provider identifier. The name of an [OpenID Connect
		// Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_openid_connect_provider).
		openid_provider_name!: string
	})

	#subscription_key_parameter_names: close({
		// The name of the HTTP Header which should be used for the Subscription Key.
		header!: string

		// The name of the QueryString parameter which should be used for the Subscription Key.
		query!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/import/$defs/wsdl_selector": close({
		// The name of endpoint (port) to import from WSDL.
		endpoint_name!: string

		// The name of service to import from WSDL.
		service_name!: string
	})
}
