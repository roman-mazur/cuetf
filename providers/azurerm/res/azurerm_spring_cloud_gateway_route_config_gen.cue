package res

import "list"

azurerm_spring_cloud_gateway_route_config: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_gateway_route_config")
	close({
		open_api?: matchN(1, [#open_api, list.MaxItems(1) & [...#open_api]])
		route?:    matchN(1, [#route, [...#route]])
		timeouts?: #timeouts

		// A list of filters which are used to modify the request before sending it to
		// the target endpoint, or the received response in app level.
		filters?: [...string]
		id?:      string

		// The name which should be used for this Spring Cloud Gateway Route Config.
		name!: string

		// A list of conditions to evaluate a route for each request in app level. Each
		// predicate may be evaluated against request headers and parameter values. All
		// of the predicates associated with a route must evaluate to true for the
		// route to be matched to the request.
		predicates?: [...string]

		// The protocol of routed Spring Cloud App.
		protocol!: string

		// The ID of the Spring Cloud App.
		spring_cloud_app_id?: string

		// The ID of the Spring Cloud Gateway.
		spring_cloud_gateway_id!: string

		// Whether to enable single sign-on validation at the app level.
		sso_validation_enabled?: bool
	})

	#open_api: close({
		// The URI of OpenAPI specification.
		uri?: string
	})

	#route: close({
		// The classification tags which will be applied to methods in the generated OpenAPI documentation.
		classification_tags?: [...string]

		// The description which will be applied to methods in the generated OpenAPI documentation.
		description?: string

		// A list of filters which are used to modify the request before sending it to
		// the target endpoint, or the received response.
		filters?: [...string]

		// The route processing order.
		order!: number

		// A list of conditions to evaluate a route for each request. Each predicate may
		// be evaluated against request headers and parameter values. All of the
		// predicates associated with a route must evaluate to true for the route to be
		// matched to the request.
		predicates?: [...string]

		// Whether to enable single sign-on validation.
		sso_validation_enabled?: bool

		// The title which will be applied to methods in the generated OpenAPI documentation.
		title?: string

		// Whether to pass the currently authenticated user's identity token to the application service.
		token_relay?: bool

		// The full URI which will override `appName`.
		uri?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
