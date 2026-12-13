package res

azurerm_signalr_service_custom_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_signalr_service_custom_certificate")
	close({
		timeouts?: #timeouts

		// The certificate version of the SignalR Custom Certificate service.
		certificate_version?: string

		// The certificate ID of the SignalR Custom Certificate service.
		custom_certificate_id!: string
		id?:                    string

		// The name of the SignalR Custom Certificate.
		name!: string

		// The SignalR ID of the SignalR Custom Certificate.
		signalr_service_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
