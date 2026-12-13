package res

azurerm_digital_twins_endpoint_servicebus: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_digital_twins_endpoint_servicebus")
	close({
		timeouts?: #timeouts

		// The storage secret of the dead-lettering, whose format is
		// `https://<storageAccountname>.blob.core.windows.net/<containerName>?<SASToken>`.
		// When an endpoint can't deliver an event within a certain time period or
		// after trying to deliver the event a certain number of times, it can send the
		// undelivered event to a Storage Account.
		dead_letter_storage_secret?: string

		// The ID of the Digital Twins Instance.
		digital_twins_id!: string
		id?:               string

		// The name which should be used for this Digital Twins Service Bus Endpoint.
		name!: string

		// The primary connection string of the Service Bus Topic Authorization Rule
		// with a minimum of `send` permission.
		servicebus_primary_connection_string!: string

		// The secondary connection string of the Service Bus Topic Authorization Rule
		// with a minimum of `send` permission.
		servicebus_secondary_connection_string!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
