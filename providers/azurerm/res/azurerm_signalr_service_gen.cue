package res

import "list"

azurerm_signalr_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_signalr_service")
	close({
		cors?:              matchN(1, [#cors, [...#cors]])
		identity?:          matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		live_trace?:        matchN(1, [#live_trace, list.MaxItems(1) & [...#live_trace]])
		sku!:               matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?:          #timeouts
		upstream_endpoint?: matchN(1, [#upstream_endpoint, [...#upstream_endpoint]])

		// Whether to enable AAD auth.
		aad_auth_enabled?: bool

		// Whether Connectivity Logs are enabled.
		connectivity_logs_enabled?: bool

		// The FQDN of the SignalR service.
		hostname?: string

		// Whether HTTP Request Logs are enabled.
		http_request_logs_enabled?: bool
		id?:                        string

		// The publicly accessible IP of the SignalR service.
		ip_address?: string

		// Whether to enable local auth.
		local_auth_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether Messaging Logs are enabled.
		messaging_logs_enabled?: bool

		// The name of the SignalR service.
		name!: string

		// The primary access key for the SignalR service.
		primary_access_key?: string

		// The primary connection string for the SignalR service.
		primary_connection_string?: string

		// Whether to enable public network access.
		public_network_access_enabled?: bool

		// The publicly accessible port of the SignalR service which is designed for browser/client use.
		public_port?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary access key for the SignalR service.
		secondary_access_key?: string

		// The secondary connection string for the SignalR service.
		secondary_connection_string?: string

		// The publicly accessible port of the SignalR service which is designed for
		// customer server side use.
		server_port?: number

		// The client connection timeout.
		serverless_connection_timeout_in_seconds?: number

		// The service mode.
		service_mode?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether to request client certificate during TLS handshake.
		tls_client_cert_enabled?: bool
	})

	#cors: close({
		// A list of origins which should be able to make cross-origin calls. `*` can be
		// used to allow all calls.
		allowed_origins!: [...string]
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

	#live_trace: close({
		// Whether the log category `ConnectivityLogs` is enabled.
		connectivity_logs_enabled?: bool

		// Whether the live trace is enabled.
		enabled?: bool

		// Whether the log category `HttpRequestLogs` is enabled.
		http_request_logs_enabled?: bool

		// Whether the log category `MessagingLogs` is enabled.
		messaging_logs_enabled?: bool
	})

	#sku: close({
		// The number of units associated with this SignalR service.
		capacity!: number

		// Which tier to use.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#upstream_endpoint: close({
		// The categories to match on, or `*` for all.
		category_pattern!: [...string]

		// The events to match on, or `*` for all.
		event_pattern!: [...string]

		// The hubs to match on, or `*` for all.
		hub_pattern!: [...string]

		// The upstream URL Template. This can be a URL or a template such as
		// `http://host.com/{hub}/api/{category}/{event}`.
		url_template!: string

		// The Managed Identity IDs to be assigned to this signalR upstream setting by
		// using resource UUID as both system assigned and User Assigned Identity is
		// supported.
		user_assigned_identity_id?: string
	})
}
