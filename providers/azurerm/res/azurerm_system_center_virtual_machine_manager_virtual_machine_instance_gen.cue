package res

import "list"

azurerm_system_center_virtual_machine_manager_virtual_machine_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_system_center_virtual_machine_manager_virtual_machine_instance")
	close({
		hardware?:          matchN(1, [#hardware, list.MaxItems(1) & [...#hardware]])
		infrastructure!:    matchN(1, [#infrastructure, list.MaxItems(1) & list.MinItems(1) & [...#infrastructure]])
		network_interface?: matchN(1, [#network_interface, [...#network_interface]])
		operating_system?:  matchN(1, [#operating_system, list.MaxItems(1) & [...#operating_system]])
		storage_disk?:      matchN(1, [#storage_disk, [...#storage_disk]])
		timeouts?:          #timeouts

		// The ID of the Custom Location.
		custom_location_id!: string
		id?:                 string

		// The ID of the Hybrid Compute Machine where this System Center Virtual Machine
		// Manager Virtual Machine Instance is stored.
		scoped_resource_id!: string

		// A list of IDs of System Center Virtual Machine Manager Availability Set.
		system_center_virtual_machine_manager_availability_set_ids?: [...string]
	})

	#hardware: close({
		// The number of vCPUs for the Virtual Machine.
		cpu_count?: number

		// The max dynamic memory for the Virtual Machine.
		dynamic_memory_max_in_mb?: number

		// The min dynamic memory for the Virtual Machine.
		dynamic_memory_min_in_mb?: number

		// Whether processor compatibility mode for live migration of Virtual Machines is enabled.
		limit_cpu_for_migration_enabled?: bool

		// The size of a Virtual Machine's memory.
		memory_in_mb?: number
	})

	#infrastructure: close({
		// The type of checkpoint supported for the Virtual Machine.
		checkpoint_type?: string

		// The ID of the System Center Virtual Machine Manager Cloud resource to use for
		// deploying the Virtual Machine.
		system_center_virtual_machine_manager_cloud_id?: string

		// The ID of the System Center Virtual Machine Manager Inventory Item for System
		// Center Virtual Machine Manager Virtual Machine Instance.
		system_center_virtual_machine_manager_inventory_item_id?: string

		// The ID of the System Center Virtual Machine Manager Virtual Machine Template
		// to use for deploying the Virtual Machine.
		system_center_virtual_machine_manager_template_id?: string

		// The ID of the System Center Virtual Machine Manager Virtual Machine.
		system_center_virtual_machine_manager_virtual_machine_server_id?: string
	})

	#network_interface: close({
		// The IPv4 address type.
		ipv4_address_type?: string

		// The IPv6 address type.
		ipv6_address_type?: string

		// The MAC address type.
		mac_address_type?: string

		// The name of the Virtual Network in System Center Virtual Machine Manager
		// Server that the Network Interface is connected to.
		name!: string

		// The ID of the System Center Virtual Machine Manager Virtual Network to
		// connect the Network Interface.
		virtual_network_id?: string
	})

	#operating_system: close({
		// The admin password of the Virtual Machine.
		admin_password?: string

		// The computer name of the Virtual Machine.
		computer_name?: string
	})

	#storage_disk: close({
		// The disk bus.
		bus?: number

		// The disk bus type.
		bus_type?: string

		// The disk total size.
		disk_size_gb?: number

		// The disk LUN.
		lun?: number

		// The name of the disk.
		name?: string

		// The name of the Storage QoS policy.
		storage_qos_policy_name?: string

		// The disk ID in the System Center Virtual Machine Manager Virtual Machine Template.
		template_disk_id?: string

		// The disk VHD type.
		vhd_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
