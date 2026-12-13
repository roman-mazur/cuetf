package res

azurerm_signalr_service_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_signalr_service_custom_domain")
	close({
		timeouts?: #timeouts

		// The custom domain name of the SignalR Custom Domain.
		domain_name!: string
		id?:          string

		// The name of the SignalR Custom Domain.
		name!: string

		// The SignalR Custom Certificate ID of the SignalR Custom Domain.
		signalr_custom_certificate_id!: string

		// The SignalR ID of the SignalR Custom Domain.
		signalr_service_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
