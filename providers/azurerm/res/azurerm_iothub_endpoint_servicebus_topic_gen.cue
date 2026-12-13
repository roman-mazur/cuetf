package res

azurerm_iothub_endpoint_servicebus_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_endpoint_servicebus_topic")
	close({
		timeouts?: #timeouts

		// Type used to authenticate against the Service Bus Topic endpoint.
		authentication_type?: string

		// The connection string for the endpoint. This attribute can only be specified
		// and is mandatory when `authentication_type` is `keyBased`.
		connection_string?: string

		// URI of the Service Bus endpoint. This attribute can only be specified and is
		// mandatory when `authentication_type` is `identityBased`.
		endpoint_uri?: string

		// Name of the Service Bus Topic. This attribute can only be specified and is
		// mandatory when `authentication_type` is `identityBased`.
		entity_path?: string
		id?:          string

		// ID of the User Managed Identity used to authenticate against the Service Bus Topic endpoint.
		identity_id?: string

		// The IoTHub ID for the endpoint.
		iothub_id!: string

		// The name of the endpoint. The name must be unique across endpoint types. The
		// following names are reserved: `events`, `operationsMonitoringEvents`,
		// `fileNotifications` and `$default`.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The subscription ID for the endpoint.
		subscription_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
