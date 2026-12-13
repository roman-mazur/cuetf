package res

import "list"

azurerm_web_pubsub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_web_pubsub")
	close({
		identity?:   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		live_trace?: matchN(1, [#live_trace, list.MaxItems(1) & [...#live_trace]])
		timeouts?:   #timeouts

		// Whether to enable AAD auth.
		aad_auth_enabled?: bool

		// The number of units associated with this Web PubSub resource.
		capacity?: number

		// The publicly accessible IP of the Web PubSub service.
		external_ip?: string

		// The FQDN of the Web PubSub service.
		hostname?: string
		id?:       string

		// Whether to enable local auth.
		local_auth_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Web PubSub service.
		name!: string

		// The primary access key for the Web PubSub service.
		primary_access_key?: string

		// The primary connection string for the Web PubSub service.
		primary_connection_string?: string

		// Whether to enable public network access.
		public_network_access_enabled?: bool

		// The publicly accessible port of the Web PubSub service which is designed for browser/client use.
		public_port?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary access key for the Web PubSub service.
		secondary_access_key?: string

		// The secondary connection string for the Web PubSub service.
		secondary_connection_string?: string

		// The publicly accessible port of the Web PubSub service which is designed for
		// customer server side use.
		server_port?: number

		// Which SKU to use.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether to request client certificate during TLS handshake.
		tls_client_cert_enabled?: bool
		version?:                 string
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

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
