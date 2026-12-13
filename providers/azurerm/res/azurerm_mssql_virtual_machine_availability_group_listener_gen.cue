package res

import "list"

azurerm_mssql_virtual_machine_availability_group_listener: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_virtual_machine_availability_group_listener")
	close({
		load_balancer_configuration?: matchN(1, [
			#load_balancer_configuration,
			list.MaxItems(1) & [...#load_balancer_configuration],
		])
		multi_subnet_ip_configuration?: matchN(1, [#multi_subnet_ip_configuration, [...#multi_subnet_ip_configuration]])
		replica!:                       matchN(1, [#replica, list.MinItems(1) & [...#replica]])
		timeouts?:                      #timeouts

		// The name of the Availability Group.
		availability_group_name?: string
		id?:                      string

		// The name which should be used for the Microsoft SQL Virtual Machine Availability Group Listener.
		name!: string

		// The port of the listener.
		port?: number

		// The ID of the SQL Virtual Machine Group to create the listener.
		sql_virtual_machine_group_id!: string
	})

	#load_balancer_configuration: close({
		// The ID of the Load Balancer.
		load_balancer_id!: string

		// The private IP Address of the listener.
		private_ip_address!: string

		// The probe port of the listener.
		probe_port!: number

		// A list of SQL Virtual Machine IDs.
		sql_virtual_machine_ids!: [...string]

		// The ID of the Subnet to create the listener.
		subnet_id!: string
	})

	#multi_subnet_ip_configuration: close({
		// The private IP Address of the listener.
		private_ip_address!: string

		// The ID of the SQL Virtual Machine.
		sql_virtual_machine_id!: string

		// The ID of the Subnet to create the listener.
		subnet_id!: string
	})

	#replica: close({
		// The replica commit mode for the availability group.
		commit!: string

		// The replica failover mode for the availability group.
		failover_mode!: string

		// The replica readable secondary mode for the availability group.
		readable_secondary!: string

		// The replica role for the availability group.
		role!: string

		// The ID of the SQL Virtual Machine.
		sql_virtual_machine_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
