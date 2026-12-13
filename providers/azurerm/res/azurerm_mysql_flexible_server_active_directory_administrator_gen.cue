package res

azurerm_mysql_flexible_server_active_directory_administrator: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mysql_flexible_server_active_directory_administrator")
	close({
		timeouts?: #timeouts
		id?:       string

		// The resource ID of the identity used for AAD Authentication.
		identity_id!: string

		// The login name of the principal to set as the server administrator.
		login!: string

		// The ID of the principal to set as the server administrator. For a Managed
		// Identity this should be the Client ID of the identity.
		object_id!: string

		// The resource ID of the MySQL Flexible Server.
		server_id!: string

		// The Azure Tenant ID.
		tenant_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
