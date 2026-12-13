package res

azurerm_notification_hub_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_notification_hub_authorization_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// Whether this Authorization Rule has listen access to the Notification Hub.
		listen?: bool

		// Whether this Authorization Rule has manage access to the Notification Hub.
		manage?: bool

		// The name to use for this Authorization Rule.
		name!: string

		// The name of the Notification Hub Namespace in which the Notification Hub exists.
		namespace_name!: string

		// The name of the Notification Hub for which the Authorization Rule should be created.
		notification_hub_name!: string

		// The Primary Access Key associated with this Authorization Rule.
		primary_access_key?: string

		// The Primary Connection String associated with this Authorization Rule.
		primary_connection_string?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Secondary Access Key associated with this Authorization Rule.
		secondary_access_key?: string

		// The Secondary Connection String associated with this Authorization Rule.
		secondary_connection_string?: string

		// Whether this Authorization Rule has send access to the Notification Hub.
		send?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
