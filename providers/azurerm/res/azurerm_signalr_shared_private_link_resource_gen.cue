package res

azurerm_signalr_shared_private_link_resource: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_signalr_shared_private_link_resource")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Signalr Shared Private Link Resource.
		name!: string

		// The request message for requesting approval of the Shared Private Link Enabled Remote Resource.
		request_message?: string

		// The ID of the Signalr Service.
		signalr_service_id!: string

		// The status of a Private Endpoint connection.
		status?: string

		// The sub resource name which the Signalr Private Endpoint can connect to.
		sub_resource_name!: string

		// The ID of the Shared Private Link Enabled Remote Resource which this Signalr
		// Private Endpoint should be connected to.
		target_resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
