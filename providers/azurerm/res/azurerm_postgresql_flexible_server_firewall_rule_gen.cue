package res

azurerm_postgresql_flexible_server_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_postgresql_flexible_server_firewall_rule")
	close({
		timeouts?: #timeouts

		// The IPv4 Address defining the end of the range of addresses associated with
		// this PostgreSQL Flexible Server Firewall Rule.
		end_ip_address!: string
		id?:             string

		// The name which should be used for this PostgreSQL Flexible Server Firewall Rule.
		name!: string

		// The ID of the PostgreSQL Flexible Server from which to create this PostgreSQL
		// Flexible Server Firewall Rule.
		server_id!: string

		// The IPv4 Address defining the start of the range of addresses associated with
		// this PostgreSQL Flexible Server Firewall Rule.
		start_ip_address!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
