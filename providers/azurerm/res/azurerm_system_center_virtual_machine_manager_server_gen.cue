package res

azurerm_system_center_virtual_machine_manager_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_system_center_virtual_machine_manager_server")
	close({
		timeouts?: #timeouts

		// The ID of the Custom Location.
		custom_location_id!: string

		// The FQDN of the System Center Virtual Machine Manager Server.
		fqdn!: string
		id?:   string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the System Center Virtual Machine Manager Server.
		name!: string

		// The password that is used to connect to the System Center Virtual Machine Manager Server.
		password!: string

		// The port on which the System Center Virtual Machine Manager Server is listening.
		port?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The username that is used to connect to the System Center Virtual Machine Manager Server.
		username!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
