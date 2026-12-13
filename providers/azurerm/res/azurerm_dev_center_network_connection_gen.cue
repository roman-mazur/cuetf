package res

azurerm_dev_center_network_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_network_connection")
	close({
		timeouts?: #timeouts

		// The Azure Active Directory Join type.
		domain_join_type!: string

		// The name of the Azure Active Directory domain.
		domain_name?: string

		// The password for the account used to join domain.
		domain_password?: string

		// The username of the Azure Active Directory account (user or service account)
		// that has permissions to create computer objects in Active Directory.
		domain_username?: string
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Dev Center Network Connection.
		name!: string

		// The Azure Active Directory domain Organization Unit (OU).
		organization_unit?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Subnet.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
