package res

import "list"

azurerm_web_pubsub_socketio: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_web_pubsub_socketio")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		sku!:      matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?: #timeouts

		// Whether Azure Active Directory authentication is enabled.
		aad_auth_enabled?: bool

		// The publicly accessible IP address of the Web PubSub Service.
		external_ip?: string

		// The FQDN of the Web PubSub Service.
		hostname?: string
		id?:       string

		// Whether the connectivity log category for live trace is enabled.
		live_trace_connectivity_logs_enabled?: bool

		// Whether the live trace tool is enabled.
		live_trace_enabled?: bool

		// Whether the HTTP request log category for live trace is enabled.
		live_trace_http_request_logs_enabled?: bool

		// Whether the messaging log category for live trace is enabled.
		live_trace_messaging_logs_enabled?: bool

		// Whether local authentication using an access key is enabled.
		local_auth_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Web PubSub Service.
		name!: string

		// The primary access key for the Web PubSub Service.
		primary_access_key?: string

		// The primary connection string for the Web PubSub Service.
		primary_connection_string?: string

		// Whether public network access is enabled.
		public_network_access?: string

		// The publicly accessible port for client-side usage of the Web PubSub Service.
		public_port?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary access key for the Web PubSub Service.
		secondary_access_key?: string

		// The secondary connection string for the Web PubSub Service.
		secondary_connection_string?: string

		// The publicly accessible port for server-side usage of the Web PubSub Service.
		server_port?: number

		// The service mode of this Web PubSub Service.
		service_mode?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether the service should request a client certificate during a TLS handshake.
		tls_client_cert_enabled?: bool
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

	#sku: close({
		// The number of units associated with this Web PubSub Service.
		capacity?: number

		// The SKU to use for this Web PubSub Service.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
