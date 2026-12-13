package res

import "list"

azurerm_workloads_sap_three_tier_virtual_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_workloads_sap_three_tier_virtual_instance")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		three_tier_configuration!: matchN(1, [
			#three_tier_configuration,
			list.MaxItems(1) & list.MinItems(1) & [...#three_tier_configuration],
		])
		timeouts?: #timeouts

		// The Azure Region in which to provision the resource.
		app_location!: string

		// The environment type for the SAP Three Tier Virtual Instance.
		environment!: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the managed Resource Group for the SAP Three Tier Virtual Instance.
		managed_resource_group_name?: string

		// The network access type for managed resources.
		managed_resources_network_access_type?: string

		// The name of this SAP Three Tier Virtual Instance.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The FQDN of the SAP system.
		sap_fqdn!: string

		// The SAP Product type for the SAP Three Tier Virtual Instance.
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

	#three_tier_configuration: close({
		application_server_configuration!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/application_server_configuration",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/application_server_configuration"
			],
		])
		central_server_configuration!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/central_server_configuration",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/central_server_configuration"
			],
		])
		database_server_configuration!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/database_server_configuration",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/database_server_configuration"
			],
		])
		resource_names?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names",
			list.MaxItems(1) & [..._#defs."/$defs/three_tier_configuration/$defs/resource_names"],
		])
		transport_create_and_mount?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/transport_create_and_mount",
			list.MaxItems(1) & [..._#defs."/$defs/three_tier_configuration/$defs/transport_create_and_mount"],
		])

		// The name of the resource group in which to create the resource.
		app_resource_group_name!: string

		// The high availability type for the three tier configuration.
		high_availability_type?: string

		// Whether a secondary IP address should be added to the network interface on
		// all VMs of the SAP system being deployed.
		secondary_ip_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/application_server_configuration": close({
		virtual_machine_configuration!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration"
			],
		])

		// The number of instances for the Application Server.
		instance_count!: number

		// The resource ID of the Subnet for the Application Server.
		subnet_id!: string
	})

	_#defs:
		"/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration": close({
			image!: matchN(1, [
				_#defs."/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration/$defs/image",
				list.MaxItems(1) & list.MinItems(1) & [
					..._#defs."/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration/$defs/image"
				],
			])
			os_profile!: matchN(1, [
				_#defs."/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile",
				list.MaxItems(1) & list.MinItems(1) & [
					..._#defs."/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile"
				],
			])

			// The size of the Virtual Machine.
			virtual_machine_size!: string
		})

	_#defs:
		"/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration/$defs/image": close({
			// The offer of the platform image or marketplace image used to create the Virtual Machine.
			offer!: string

			// The publisher of the Image.
			publisher!: string

			// The SKU of the Image.
			sku!: string

			// The version of the platform image or marketplace image used to create the Virtual Machine.
			version!: string
		})

	_#defs:
		"/$defs/three_tier_configuration/$defs/application_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile": close({
			// The name of the administrator account.
			admin_username!: string

			// The SSH private key that is used to authenticate with the Virtual Machine.
			ssh_private_key!: string

			// The SSH public key that is used to authenticate with the Virtual Machine.
			ssh_public_key!: string
		})

	_#defs: "/$defs/three_tier_configuration/$defs/central_server_configuration": close({
		virtual_machine_configuration!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration"
			],
		])

		// The number of instances for the Central Server.
		instance_count!: number

		// The resource ID of the Subnet for the Central Server.
		subnet_id!: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration": close({
		image!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration/$defs/image",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration/$defs/image"
			],
		])
		os_profile!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile"
			],
		])

		// The size of the Virtual Machine.
		virtual_machine_size!: string
	})

	_#defs:
		"/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration/$defs/image": close({
			// The offer of the platform image or marketplace image used to create the Virtual Machine.
			offer!: string

			// The publisher of the Image.
			publisher!: string

			// The SKU of the Image.
			sku!: string

			// The version of the platform image or marketplace image used to create the Virtual Machine.
			version!: string
		})

	_#defs:
		"/$defs/three_tier_configuration/$defs/central_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile": close({
			// The name of the administrator account.
			admin_username!: string

			// The SSH public key that is used to authenticate with the Virtual Machine.
			ssh_private_key!: string

			// The SSH private key that is used to authenticate with the Virtual Machine.
			ssh_public_key!: string
		})

	_#defs: "/$defs/three_tier_configuration/$defs/database_server_configuration": close({
		disk_volume_configuration?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/disk_volume_configuration",
			[
				..._#defs."/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/disk_volume_configuration"
			],
		])
		virtual_machine_configuration!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration"
			],
		])

		// The database type for the Database Server.
		database_type?: string

		// The number of instances for the Database Server.
		instance_count!: number

		// The resource ID of the Subnet for the Database Server.
		subnet_id!: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/disk_volume_configuration": close({
		// The total number of disks required for the concerned volume.
		number_of_disks!: number

		// The size of the Disk in GB.
		size_in_gb!: number

		// The name of the Disk SKU.
		sku_name!: string

		// The volume name of the database disk.
		volume_name!: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration": close({
		image!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration/$defs/image",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration/$defs/image"
			],
		])
		os_profile!: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile"
			],
		])

		// The size of the Virtual Machine.
		virtual_machine_size!: string
	})

	_#defs:
		"/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration/$defs/image": close({
			// The offer of the platform image or marketplace image used to create the Virtual Machine.
			offer!: string

			// The publisher of the Image.
			publisher!: string

			// The SKU of the Image.
			sku!: string

			// The version of the platform image or marketplace image used to create the Virtual Machine.
			version!: string
		})

	_#defs:
		"/$defs/three_tier_configuration/$defs/database_server_configuration/$defs/virtual_machine_configuration/$defs/os_profile": close({
			// The name of the administrator account.
			admin_username!: string

			// The SSH public key that is used to authenticate with the Virtual Machine.
			ssh_private_key!: string

			// The SSH private key that is used to authenticate with the Virtual Machine.
			ssh_public_key!: string
		})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names": close({
		application_server?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server",
			list.MaxItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server"
			],
		])
		central_server?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server",
			list.MaxItems(1) & [..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server"],
		])
		database_server?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server",
			list.MaxItems(1) & [..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server"],
		])
		shared_storage?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/shared_storage",
			list.MaxItems(1) & [..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/shared_storage"],
		])
	})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server": close({
		virtual_machine?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server/$defs/virtual_machine",
			[
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server/$defs/virtual_machine"
			],
		])

		// The full name for the Availability Set.
		availability_set_name?: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server/$defs/virtual_machine": close({
		data_disk?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server/$defs/virtual_machine/$defs/data_disk",
			[
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server/$defs/virtual_machine/$defs/data_disk"
			],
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

	_#defs:
		"/$defs/three_tier_configuration/$defs/resource_names/$defs/application_server/$defs/virtual_machine/$defs/data_disk": close({
			// A list of full names of Data Disks per Volume.
			names!: [...string]

			// The name of the Volume.
			volume_name!: string
		})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server": close({
		load_balancer?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/load_balancer",
			list.MaxItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/load_balancer"
			],
		])
		virtual_machine?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/virtual_machine",
			[
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/virtual_machine"
			],
		])

		// The full name for the Availability Set.
		availability_set_name?: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/load_balancer": close({
		// A list of Backend Pool names for the Load Balancer.
		backend_pool_names?: [...string]

		// A list of Frontend IP Configuration names.
		frontend_ip_configuration_names?: [...string]

		// A list of Health Probe names.
		health_probe_names?: [...string]

		// The full resource name of the Load Balancer.
		name?: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/virtual_machine": close({
		data_disk?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/virtual_machine/$defs/data_disk",
			[
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/virtual_machine/$defs/data_disk"
			],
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

	_#defs:
		"/$defs/three_tier_configuration/$defs/resource_names/$defs/central_server/$defs/virtual_machine/$defs/data_disk": close({
			// A list of full names of Data Disks per Volume.
			names!: [...string]

			// The name of the Volume.
			volume_name!: string
		})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server": close({
		load_balancer?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/load_balancer",
			list.MaxItems(1) & [
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/load_balancer"
			],
		])
		virtual_machine?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/virtual_machine",
			[
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/virtual_machine"
			],
		])

		// The full name for the Availability Set.
		availability_set_name?: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/load_balancer": close({
		// A list of Backend Pool names for the Load Balancer.
		backend_pool_names?: [...string]

		// A list of Frontend IP Configuration names.
		frontend_ip_configuration_names?: [...string]

		// A list of Health Probe names.
		health_probe_names?: [...string]

		// The full resource name of the Load Balancer.
		name?: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/virtual_machine": close({
		data_disk?: matchN(1, [
			_#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/virtual_machine/$defs/data_disk",
			[
				..._#defs."/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/virtual_machine/$defs/data_disk"
			],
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

	_#defs:
		"/$defs/three_tier_configuration/$defs/resource_names/$defs/database_server/$defs/virtual_machine/$defs/data_disk": close({
			// A list of full names of Data Disks per Volume.
			names!: [...string]

			// The name of the Volume.
			volume_name!: string
		})

	_#defs: "/$defs/three_tier_configuration/$defs/resource_names/$defs/shared_storage": close({
		// The full name of the Shared Storage Account.
		account_name?: string

		// The full name of Private Endpoint for the Shared Storage Account.
		private_endpoint_name?: string
	})

	_#defs: "/$defs/three_tier_configuration/$defs/transport_create_and_mount": close({
		// The ID of the Resource Group of the transport File Share.
		resource_group_id?: string

		// The name of the Storage Account of the File Share.
		storage_account_name?: string
	})
}
