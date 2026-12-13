package data

azurerm_signalr_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_signalr_service")
	close({
		timeouts?: #timeouts

		// Whether Entra ID authentication is enabled for this SignalR service.
		aad_auth_enabled?: bool

		// Whether Connectivity Logs are enabled.
		connectivity_logs_enabled?: bool
		cors?:                      [...close({allowed_origins?: [...string]})]

		// The FQDN of the SignalR service.
		hostname?: string

		// Whether HTTP Request Logs are enabled.
		http_request_logs_enabled?: bool

		// The publicly accessible IP of the SignalR service.
		ip_address?: string
		id?:         string

		// Whether local authentication is enabled for this SignalR service.
		local_auth_enabled?: bool
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The supported Azure location where the SignalR service exists.
		location?: string

		// Whether Messaging Logs are enabled.
		messaging_logs_enabled?: bool
		live_trace?: [...close({
			connectivity_logs_enabled?: bool
			enabled?:                   bool
			http_request_logs_enabled?: bool
			messaging_logs_enabled?:    bool
		})]

		// The name of the SignalR service.
		name!: string

		// The primary access key of the SignalR service.
		primary_access_key?: string

		// The primary connection string of the SignalR service.
		primary_connection_string?: string

		// Whether public network access is enabled for this SignalR service.
		public_network_access_enabled?: bool

		// The publicly accessible port of the SignalR service which is designed for browser/client use.
		public_port?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The secondary access key of the SignalR service.
		secondary_access_key?: string

		// The secondary connection string of the SignalR service.
		secondary_connection_string?: string

		// The publicly accessible port of the SignalR service which is designed for
		// customer server side use.
		server_port?: number

		// The serverless connection timeout of this SignalR service.
		serverless_connection_timeout_in_seconds?: number

		// The service mode.
		service_mode?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// Whether a TLS client certificate is enabled for this SignalR service.
		tls_client_cert_enabled?: bool
		sku?: [...close({
			capacity?: number
			name?:     string
		})]
		upstream_endpoint?: [...close({
			category_pattern?:          [...string]
			event_pattern?:             [...string]
			hub_pattern?:               [...string]
			url_template?:              string
			user_assigned_identity_id?: string
		})]
	})

	#timeouts: close({read?: string})
}
