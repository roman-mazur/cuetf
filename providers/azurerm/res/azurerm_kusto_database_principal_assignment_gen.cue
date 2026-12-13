package res

azurerm_kusto_database_principal_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_database_principal_assignment")
	close({
		timeouts?: #timeouts

		// The name of the cluster in which to create the resource.
		cluster_name!: string

		// The name of the database in which to create the resource.
		database_name!: string
		id?:            string

		// The name of the kusto principal assignment.
		name!: string

		// The object ID of the principal.
		principal_id!: string

		// The name of the principal.
		principal_name?: string

		// The type of the principal.
		principal_type!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The database role assigned to the principal.
		role!: string

		// The tenant ID in which the principal resides.
		tenant_id!: string

		// The name of the tenant.
		tenant_name?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
