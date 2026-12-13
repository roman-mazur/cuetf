package res

azurerm_mssql_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_firewall_rule")
	close({
		timeouts?: #timeouts

		// The ending IP address to allow through the firewall for this rule.
		end_ip_address!: string
		id?:             string

		// The name of the firewall rule.
		name!: string

		// The resource ID of the SQL Server on which to create the Firewall Rule.
		server_id!: string

		// The starting IP address to allow through the firewall for this rule.
		start_ip_address!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
