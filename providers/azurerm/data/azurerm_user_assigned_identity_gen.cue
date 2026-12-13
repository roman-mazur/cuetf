package data

azurerm_user_assigned_identity: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_user_assigned_identity")
	close({
		timeouts?:  #timeouts
		client_id?: string

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		isolation_scope?:     string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		name!:         string
		principal_id?: string
		tenant_id?:    string
	})

	#timeouts: close({read?: string})
}
