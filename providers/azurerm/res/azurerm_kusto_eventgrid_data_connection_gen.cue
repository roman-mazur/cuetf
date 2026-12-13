package res

azurerm_kusto_eventgrid_data_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_eventgrid_data_connection")
	close({
		timeouts?: #timeouts

		// The blob storage event type that needs to be processed.
		blob_storage_event_type?: string

		// The name of the Kusto Cluster this data connection will be added to.
		cluster_name!: string

		// The data format of the EventHub messages.
		data_format?: string

		// The name of the Kusto Database this data connection will be added to.
		database_name!: string

		// Indication for database routing information from the data connection, by
		// default only database routing information is allowed.
		database_routing_type?: string

		// The resource ID of the Event Grid that is subscribed to the Storage Account events.
		eventgrid_event_subscription_id?: string

		// The Event Hub consumer group this data connection will use for ingestion.
		eventhub_consumer_group_name!: string

		// The resource ID of the Event Hub this data connection will use for ingestion.
		eventhub_id!: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// Empty for non-managed identity based data connection. For System Assigned
		// Identity, provide cluster resource ID. For User Assigned Identity (UAI)
		// provide the UAI resource ID.
		managed_identity_id?: string

		// The mapping rule used for the message ingestion. Mapping rule must exist
		// before resource is created.
		mapping_rule_name?: string

		// The name of the Kusto Event Grid Data Connection to create.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the first record of every file is ignored.
		skip_first_record?: bool

		// The resource ID of the Storage Account this data connection will use for ingestion.
		storage_account_id!: string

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
