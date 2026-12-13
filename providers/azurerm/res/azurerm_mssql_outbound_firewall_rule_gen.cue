package res

azurerm_mssql_outbound_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_outbound_firewall_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the outbound firewall rule. This should be an FQDN.
		name!: string

		// The resource ID of the SQL Server on which to create the Outbound Firewall Rule.
		server_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
