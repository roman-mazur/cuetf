package res

import "list"

azurerm_workloads_sap_single_node_virtual_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_workloads_sap_single_node_virtual_instance")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		single_server_configuration!: matchN(1, [
			#single_server_configuration,
			list.MaxItems(1) & list.MinItems(1) & [...#single_server_configuration],
		])
		timeouts?: #timeouts

		// The Azure Region in which to provision the resource.
		app_location!: string

		// The environment type for the SAP Single Node Virtual Instance.
		environment!: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the managed Resource Group for the SAP Single Node Virtual Instance.
		managed_resource_group_name?: string

		// The network access type for managed resources.
		managed_resources_network_access_type?: string

		// The name of this SAP Single Node Virtual Instance.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The fully qualified domain name for the SAP system.
		sap_fqdn!: string

		// The SAP Product type for the SAP Single Node Virtual Instance.
		sap_product!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#single_server_configuration: close({
		disk_volume_configuration?: matchN(1, [
			_#defs."/$defs/single_server_configuration/$defs/disk_volume_configuration",
			[..._#defs."/$defs/single_server_configuration/$defs/disk_volume_configuration"],
		])
		virtual_machine_configuration!: matchN(1, [
			_#defs."/$defs/single_server_configuration/$defs/virtual_machine_configuration",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/single_server_configuration/$defs/virtual_machine_configuration"
			],
		])
		virtual_machine_resource_names?: matchN(1, [
			_#defs."/$defs/single_server_configuration/$defs/virtual_machine_resource_names",
			list.MaxItems(1) & [..._#defs."/$defs/single_server_configuration/$defs/virtual_machine_resource_names"],
		])

		// The name of the resource group in which to create the resource.
		app_resource_group_name!: string

		// The supported SAP database type.
		database_type?: string

		// Whether a secondary IP address should be added to the network interface on
		// all VMs of the SAP system being deployed.
		secondary_ip_enabled?: bool

		// The resource ID of the Subnet for the SAP Single Node Virtual Instance.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/single_server_configuration/$defs/disk_volume_configuration": close({
		// The total number of disks required for the concerned volume.
		number_of_disks!: number

		// The size of the Disk in GB.
		size_in_gb!: number

		// The name of the Disk SKU.
		sku_name!: string

		// The volume name of the database disk.
		volume_name!: string
	})

	_#defs: "/$defs/single_server_configuration/$defs/virtual_machine_configuration": close({
		image!: matchN(1, [
			_#defs."/$defs/single_server_configuration/$defs/virtual_machine_configuration/$defs/image",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/single_server_configuration/$defs/virtual_machine_configuration/$defs/image"
			],
		])
		os_profile!: matchN(1, [
			_#defs."/$defs/single_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/single_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile"
			],
		])

		// The size of the Virtual Machine.
		virtual_machine_size!: string
	})

	_#defs: "/$defs/single_server_configuration/$defs/virtual_machine_configuration/$defs/image": close({
		// The offer of the platform image or marketplace image used to create the Virtual Machine.
		offer!: string

		// The publisher of the Image.
		publisher!: string

		// The SKU of the Image.
		sku!: string

		// The version of the platform image or marketplace image used to create the Virtual Machine.
		version!: string
	})

	_#defs: "/$defs/single_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile": close({
		// The name of the administrator account.
		admin_username!: string

		// The SSH public key that is used to authenticate with the Virtual Machine.
		ssh_private_key!: string

		// The SSH private key that is used to authenticate with the Virtual Machine.
		ssh_public_key!: string
	})

	_#defs: "/$defs/single_server_configuration/$defs/virtual_machine_resource_names": close({
		data_disk?: matchN(1, [
			_#defs."/$defs/single_server_configuration/$defs/virtual_machine_resource_names/$defs/data_disk",
			[..._#defs."/$defs/single_server_configuration/$defs/virtual_machine_resource_names/$defs/data_disk"],
		])

		// The full name of the host of the Virtual Machine.
		host_name?: string

		// A list of full names for the Network Interface of the Virtual Machine.
		network_interface_names?: [...string]

		// The full name of the OS Disk attached to the Virtual Machine.
		os_disk_name?: string

		// The full name of the Virtual Machine in a single server SAP system.
		virtual_machine_name?: string
	})

	_#defs: "/$defs/single_server_configuration/$defs/virtual_machine_resource_names/$defs/data_disk": close({
		// A list of full names of Data Disks per Volume.
		names!: [...string]

		// The name of the Volume.
		volume_name!: string
	})
}
