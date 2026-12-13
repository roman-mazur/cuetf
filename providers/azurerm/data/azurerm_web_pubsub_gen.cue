package data

azurerm_web_pubsub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_web_pubsub")
	close({
		timeouts?:         #timeouts
		aad_auth_enabled?: bool

		// The FQDN of the Web Pubsub service.
		hostname?: string
		capacity?: number

		// The Azure location where the Web Pubsub service exists.
		location?:    string
		external_ip?: string

		// The name of the Web Pubsub service.
		name!: string

		// The primary access key of the Web Pubsub service.
		primary_access_key?: string
		id?:                 string

		// The primary connection string of the Web Pubsub service.
		primary_connection_string?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The publicly accessible port of the Web Pubsub service which is designed for browser/client use.
		public_port?: number
		live_trace?: [...close({
			connectivity_logs_enabled?: bool
			enabled?:                   bool
			http_request_logs_enabled?: bool
			messaging_logs_enabled?:    bool
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		local_auth_enabled?:  bool

		// The secondary access key of the Web Pubsub service.
		secondary_access_key?: string

		// The secondary connection string of the Web Pubsub service.
		secondary_connection_string?: string

		// The publicly accessible port of the Web Pubsub service which is designed for
		// customer server side use.
		server_port?: number

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		public_network_access_enabled?: bool
		sku?:                           string
		tls_client_cert_enabled?:       bool
		version?:                       string
	})

	#timeouts: close({read?: string})
}
