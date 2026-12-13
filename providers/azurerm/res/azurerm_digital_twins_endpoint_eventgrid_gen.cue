package res

azurerm_digital_twins_endpoint_eventgrid: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_digital_twins_endpoint_eventgrid")
	close({
		timeouts?: #timeouts

		// The storage secret of the dead-lettering, whose format is
		// `https://<storageAccountname>.blob.core.windows.net/<containerName>?<SASToken>`.
		// When an endpoint can't deliver an event within a certain time period or
		// after trying to deliver the event a certain number of times, it can send the
		// undelivered event to a Storage Account.
		dead_letter_storage_secret?: string

		// The resource ID of the Digital Twins Instance.
		digital_twins_id!: string

		// The endpoint of the Event Grid Topic.
		eventgrid_topic_endpoint!: string

		// The primary access key of the Event Grid Topic.
		eventgrid_topic_primary_access_key!: string

		// The secondary access key of the Event Grid Topic.
		eventgrid_topic_secondary_access_key!: string
		id?:                                   string

		// The name which should be used for this Digital Twins Eventgrid Endpoint.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
