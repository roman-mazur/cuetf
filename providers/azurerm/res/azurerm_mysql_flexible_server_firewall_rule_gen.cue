package res

azurerm_mysql_flexible_server_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mysql_flexible_server_firewall_rule")
	close({
		timeouts?: #timeouts

		// The End IP Address associated with this Firewall Rule.
		end_ip_address!: string
		id?:             string

		// The name of the MySQL Firewall Rule.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the MySQL Flexible Server.
		server_name!: string

		// The Start IP Address associated with this Firewall Rule.
		start_ip_address!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
