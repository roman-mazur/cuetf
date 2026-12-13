package res

azurerm_kusto_iothub_data_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_iothub_data_connection")
	close({
		timeouts?: #timeouts

		// The name of the Kusto Cluster this data connection will be added to.
		cluster_name!: string

		// The IotHub consumer group this data connection will use for ingestion.
		consumer_group!: string

		// The data format of the IoTHub messages.
		data_format?: string

		// The name of the Kusto Database this data connection will be added to.
		database_name!: string

		// Indication for database routing information from the data connection, by
		// default only database routing information is allowed.
		database_routing_type?: string

		// The System Properties that each IoT Hub message should contain.
		event_system_properties?: [...string]
		id?:                      string

		// The resource ID of the IotHub this data connection will use for ingestion.
		iothub_id!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The mapping rule used for the message ingestion. Mapping rule must exist
		// before resource is created.
		mapping_rule_name?: string

		// The name of the Kusto IotHub Data Connection to create.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The date after which data should be retrieved from IoT Hub. When defined, the
		// data connection retrieves existing events created since the specified
		// retrieval start date. It can only retrieve events retained by the IoT Hub,
		// based on its retention period.
		retrieval_start_date?: string

		// The IotHub Shared Access Policy this data connection will use for ingestion,
		// which must have read permission.
		shared_access_policy_name!: string

		// The target table name used for the message ingestion. Table must exist before
		// resource is created.
		table_name?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
