package res

import "list"

azurerm_spring_cloud_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_gateway")
	close({
		api_metadata?:         matchN(1, [#api_metadata, list.MaxItems(1) & [...#api_metadata]])
		client_authorization?: matchN(1, [#client_authorization, list.MaxItems(1) & [...#client_authorization]])
		cors?:                 matchN(1, [#cors, list.MaxItems(1) & [...#cors]])
		local_response_cache_per_instance?: matchN(1, [
			#local_response_cache_per_instance,
			list.MaxItems(1) & [...#local_response_cache_per_instance],
		])
		local_response_cache_per_route?: matchN(1, [
			#local_response_cache_per_route,
			list.MaxItems(1) & [...#local_response_cache_per_route],
		])
		quota?:    matchN(1, [#quota, list.MaxItems(1) & [...#quota]])
		sso?:      matchN(1, [#sso, list.MaxItems(1) & [...#sso]])
		timeouts?: #timeouts

		// A list of Spring Cloud Application Performance Monitoring IDs.
		application_performance_monitoring_ids?: [...string]

		// A list of application performance monitoring types used in the Spring Cloud Gateway.
		application_performance_monitoring_types?: [...string]

		// The environment variables of the Spring Cloud Gateway as a map of key-value pairs.
		environment_variables?: [string]: string

		// Whether to allow only HTTPS.
		https_only?: bool
		id?:         string

		// The required instance count of the Spring Cloud Gateway.
		instance_count?: number

		// The name which should be used for this Spring Cloud Gateway.
		name!: string

		// Whether the Spring Cloud Gateway exposes endpoint.
		public_network_access_enabled?: bool

		// The sensitive environment variables of the Spring Cloud Gateway as a map of key-value pairs.
		sensitive_environment_variables?: [string]: string

		// The ID of the Spring Cloud Service.
		spring_cloud_service_id!: string

		// URL of the Spring Cloud Gateway, exposed when `public_network_access_enabled` is true.
		url?: string
	})

	#api_metadata: close({
		// Detailed description of the APIs available on the Gateway instance.
		description?: string

		// Location of additional documentation for the APIs available on the Gateway instance.
		documentation_url?: string

		// Base URL that API consumers will use to access APIs on the Gateway instance.
		server_url?: string

		// The title describing the context of the APIs available on the Gateway instance.
		title?: string

		// The version of APIs available on this Gateway instance.
		version?: string
	})

	#client_authorization: close({
		// The Spring Cloud Certificate IDs of the Spring Cloud Gateway.
		certificate_ids?: [...string]

		// Whether the client certificate verification is enabled.
		verification_enabled?: bool
	})

	#cors: close({
		// Allowed headers in cross-site requests. The special value `*` allows actual
		// requests to send any header.
		allowed_headers?: [...string]

		// Allowed HTTP methods on cross-site requests. The special value `*` allows all
		// methods. If not set, `GET` and `HEAD` are allowed by default.
		allowed_methods?: [...string]

		// Allowed origin patterns to make cross-site requests.
		allowed_origin_patterns?: [...string]

		// Allowed origins to make cross-site requests. The special value `*` allows all domains.
		allowed_origins?: [...string]

		// Whether user credentials are supported on cross-site requests.
		credentials_allowed?: bool

		// HTTP response headers to expose for cross-site requests.
		exposed_headers?: [...string]

		// How long, in seconds, the response from a pre-flight request can be cached by clients.
		max_age_seconds?: number
	})

	#local_response_cache_per_instance: close({
		// The maximum size of cache (10MB, 900KB, 1GB...) to determine if the cache
		// needs to evict some entries.
		size?: string

		// The time before a cached entry is expired (300s, 5m, 1h...).
		time_to_live?: string
	})

	#local_response_cache_per_route: close({
		// The maximum size of cache (10MB, 900KB, 1GB...) to determine if the cache
		// needs to evict some entries.
		size?: string

		// The time before a cached entry is expired (300s, 5m, 1h...).
		time_to_live?: string
	})

	#quota: close({
		// The required CPU of the Spring Cloud Deployment.
		cpu?: string

		// The required memory size of the Spring Cloud Deployment.
		memory?: string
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
