package res

import "list"

azurerm_api_management_backend: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_backend")
	close({
		circuit_breaker_rule?:   matchN(1, [#circuit_breaker_rule, list.MaxItems(1) & [...#circuit_breaker_rule]])
		credentials?:            matchN(1, [#credentials, list.MaxItems(1) & [...#credentials]])
		proxy?:                  matchN(1, [#proxy, list.MaxItems(1) & [...#proxy]])
		service_fabric_cluster?: matchN(1, [#service_fabric_cluster, list.MaxItems(1) & [...#service_fabric_cluster]])
		timeouts?:               #timeouts
		tls?:                    matchN(1, [#tls, list.MaxItems(1) & [...#tls]])
		api_management_name!:    string

		// The description of the backend.
		description?: string

		// The name of the API Management backend.
		name!: string
		id?:   string

		// The protocol used by the backend host.
		protocol!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The management URI of the backend host in an external system. This URI can be
		// the ARM Resource ID of Logic Apps, Function Apps or API Apps, or the
		// management endpoint of a Service Fabric Cluster.
		resource_id?: string

		// The title of the backend.
		title?: string

		// The backend host URL should be specified in the format
		// `"https://backend.com/api"`, avoiding trailing slashes (/) to minimize
		// misconfiguration risks. Azure API Management instance will append the
		// backend resource name to this URL. This URL typically serves as the
		// `base-url` in the
		// [`set-backend-service`](https://learn.microsoft.com/azure/api-management/set-backend-service-policy)
		// policy, enabling seamless transitions from frontend to backend.
		url!: string
	})

	#circuit_breaker_rule: close({
		failure_condition!: matchN(1, [
			_#defs."/$defs/circuit_breaker_rule/$defs/failure_condition",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/circuit_breaker_rule/$defs/failure_condition"],
		])

		// Whether the circuit breaker should honour `Retry-After` requests.
		accept_retry_after_enabled?: bool

		// The name of the circuit breaker rule.
		name!: string

		// The duration for which the circuit remains open before retrying, in ISO 8601 format.
		trip_duration!: string
	})

	#credentials: close({
		authorization?: matchN(1, [
			_#defs."/$defs/credentials/$defs/authorization",
			list.MaxItems(1) & [..._#defs."/$defs/credentials/$defs/authorization"],
		])

		// A list of client certificate thumbprints to present to the backend host. The
		// certificates must exist within the API Management Service.
		certificate?: [...string]

		// A mapping of header parameters to pass to the backend host. The keys are the
		// header names and the values are a comma separated string of header values.
		// This is converted to a list before being passed to the API.
		header?: [string]: string

		// A mapping of query parameters to pass to the backend host. The keys are the
		// query names and the values are a comma separated string of query values.
		// This is converted to a list before being passed to the API.
		query?: [string]: string
	})

	#proxy: close({
		// The password to connect to the proxy server.
		password?: string

		// The URL of the proxy server.
		url!: string

		// The username to connect to the proxy server.
		username?: string
	})

	#service_fabric_cluster: close({
		server_x509_name?: matchN(1, [
			_#defs."/$defs/service_fabric_cluster/$defs/server_x509_name",
			[..._#defs."/$defs/service_fabric_cluster/$defs/server_x509_name"],
		])

		// The client certificate resource ID for the management endpoint.
		client_certificate_id?: string

		// The client certificate thumbprint for the management endpoint.
		client_certificate_thumbprint?: string

		// A list of cluster management endpoints.
		management_endpoints!: [...string]

		// The maximum number of retries when attempting resolve the partition.
		max_partition_resolution_retries!: number

		// A list of thumbprints of the server certificates of the Service Fabric Cluster.
		server_certificate_thumbprints?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#tls: close({
		// Flag indicating whether SSL certificate chain validation should be done when
		// using self-signed certificates for the backend host.
		validate_certificate_chain?: bool

		// Flag indicating whether SSL certificate name validation should be done when
		// using self-signed certificates for the backend host.
		validate_certificate_name?: bool
	})

	_#defs: "/$defs/circuit_breaker_rule/$defs/failure_condition": close({
		status_code_range?: matchN(1, [
			_#defs."/$defs/circuit_breaker_rule/$defs/failure_condition/$defs/status_code_range",
			list.MaxItems(10) & [
				..._#defs."/$defs/circuit_breaker_rule/$defs/failure_condition/$defs/status_code_range"
			],
		])

		// The number of failures within the specified interval that will trigger the circuit breaker.
		count?: number

		// A list of error reasons to consider as failures.
		error_reasons?: [...string]

		// The time window over which failures are counted, in ISO 8601 format.
		interval_duration!: string

		// The percentage of failures within the specified interval that will trigger the circuit breaker.
		percentage?: number
	})

	_#defs: "/$defs/circuit_breaker_rule/$defs/failure_condition/$defs/status_code_range": close({
		// The maximum HTTP status code to consider as a failure.
		max!: number

		// The minimum HTTP status code to consider as a failure.
		min!: number
	})

	_#defs: "/$defs/credentials/$defs/authorization": close({
		// The authentication Parameter value.
		parameter?: string

		// The authentication Scheme name.
		scheme?: string
	})

	_#defs: "/$defs/service_fabric_cluster/$defs/server_x509_name": close({
		// The thumbprint for the issuer of the certificate.
		issuer_certificate_thumbprint!: string

		// The common name of the certificate.
		name!: string
	})
}
