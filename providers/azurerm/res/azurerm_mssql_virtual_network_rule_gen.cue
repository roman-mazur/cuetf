package res

azurerm_mssql_virtual_network_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_virtual_network_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// Create the Virtual Network rule before the subnet has the Virtual Network
		// service endpoint enabled.
		ignore_missing_vnet_service_endpoint?: bool

		// The name of the SQL Virtual Network rule.
		name!: string

		// The resource ID of the SQL Server to which this SQL Virtual Network rule will be applied.
		server_id!: string

		// The ID of the subnet from which the SQL server will accept communications.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
