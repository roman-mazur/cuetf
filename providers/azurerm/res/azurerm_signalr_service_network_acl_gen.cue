package res

import "list"

azurerm_signalr_service_network_acl: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_signalr_service_network_acl")
	close({
		private_endpoint?: matchN(1, [#private_endpoint, [...#private_endpoint]])
		public_network!:   matchN(1, [#public_network, list.MaxItems(1) & list.MinItems(1) & [...#public_network]])
		timeouts?:         #timeouts
		default_action!:   string

		// The ID of the SignalR service.
		signalr_service_id!: string
		id?:                 string
	})

	#private_endpoint: close({
		// The allowed request types for the Private Endpoint Connection.
		allowed_request_types?: [...string]

		// The denied request types for the Private Endpoint Connection.
		denied_request_types?: [...string]

		// The ID of the Private Endpoint which is based on the SignalR service.
		id!: string
	})

	#public_network: close({
		// The allowed request types for the public network.
		allowed_request_types?: [...string]

		// The denied request types for the public network.
		denied_request_types?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
