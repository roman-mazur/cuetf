package res

azurerm_mssql_managed_instance_active_directory_administrator: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_managed_instance_active_directory_administrator")
	close({
		timeouts?: #timeouts

		// When `true`, only permit logins from AAD users and administrators. When
		// `false`, also allow local database users.
		azuread_authentication_only?: bool
		id?:                          string

		// The login name of the principal to set as the Managed Instance Administrator.
		login_username!: string

		// The ID of the Azure SQL Managed Instance for which to set the administrator.
		managed_instance_id!: string

		// The Object ID of the principal to set as the Managed Instance Administrator.
		object_id!: string

		// The Azure Active Directory Tenant ID.
		tenant_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
