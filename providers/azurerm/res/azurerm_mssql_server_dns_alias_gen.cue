package res

azurerm_mssql_server_dns_alias: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_server_dns_alias")
	close({
		timeouts?: #timeouts

		// The fully qualified DNS record for alias.
		dns_record?: string
		id?:         string

		// The ID of the mssql server.
		mssql_server_id!: string

		// The name which should be used for this MSSQL Server DNS Alias.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
