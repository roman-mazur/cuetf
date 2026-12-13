package res

azurerm_postgresql_flexible_server_active_directory_administrator: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_postgresql_flexible_server_active_directory_administrator")
	close({
		timeouts?: #timeouts
		id?:       string

		// The object ID of a user, Service Principal or security group in the Azure
		// Active Directory tenant set as the Flexible Server Admin.
		object_id!: string

		// The name of Azure Active Directory principal.
		principal_name!: string

		// The type of Azure Active Directory principal.
		principal_type!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the PostgreSQL Flexible Server on which to set the administrator.
		server_name!: string

		// The Azure Tenant ID.
		tenant_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
