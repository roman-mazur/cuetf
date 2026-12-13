package res

import "list"

azurerm_orchestrated_virtual_machine_scale_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_orchestrated_virtual_machine_scale_set")
	close({
		additional_capabilities?: matchN(1, [#additional_capabilities, list.MaxItems(1) & [...#additional_capabilities]])
		automatic_instance_repair?: matchN(1, [
			#automatic_instance_repair,
			list.MaxItems(1) & [...#automatic_instance_repair],
		])
		boot_diagnostics?:       matchN(1, [#boot_diagnostics, list.MaxItems(1) & [...#boot_diagnostics]])
		data_disk?:              matchN(1, [#data_disk, [...#data_disk]])
		extension?:              matchN(1, [#extension, [...#extension]])
		identity?:               matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		network_interface?:      matchN(1, [#network_interface, [...#network_interface]])
		os_disk?:                matchN(1, [#os_disk, list.MaxItems(1) & [...#os_disk]])
		os_profile?:             matchN(1, [#os_profile, list.MaxItems(1) & [...#os_profile]])
		plan?:                   matchN(1, [#plan, list.MaxItems(1) & [...#plan]])
		priority_mix?:           matchN(1, [#priority_mix, list.MaxItems(1) & [...#priority_mix]])
		rolling_upgrade_policy?: matchN(1, [#rolling_upgrade_policy, list.MaxItems(1) & [...#rolling_upgrade_policy]])
		sku_profile?:            matchN(1, [#sku_profile, list.MaxItems(1) & [...#sku_profile]])
		source_image_reference?: matchN(1, [#source_image_reference, list.MaxItems(1) & [...#source_image_reference]])
		termination_notification?: matchN(1, [
			#termination_notification,
			list.MaxItems(1) & [...#termination_notification],
		])
		timeouts?: #timeouts

		// Whether to enable automatic zone balance. Requires `zones` to be set. When
		// set to `true`, a health extension must be configured.
		automatic_zone_rebalancing_enabled?: bool

		// The ID of the Capacity Reservation Group which the Virtual Machine Scale Set
		// should be allocated to.
		capacity_reservation_group_id?: string

		// Whether disks attached to this Virtual Machine Scale Set should be encrypted
		// by enabling Encryption at Host.
		encryption_at_host_enabled?: bool

		// The Policy which should be used by Spot Virtual Machines that are Evicted from the Scale Set.
		eviction_policy?: string

		// Whether extension operations should be allowed on the Virtual Machine Scale Set.
		extension_operations_enabled?: bool

		// The time allotted for all extensions to start. The time duration should be
		// between 15 minutes and 120 minutes (inclusive) and should be specified in
		// ISO 8601 format.
		extensions_time_budget?: string
		id?:                     string

		// The number of Virtual Machines in the Virtual Machine Scale Set.
		instances?: number

		// The type of on-premise license (also known as Azure Hybrid Use Benefit) which
		// should be used for this Virtual Machine Scale Set.
		license_type?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The maximum price you're willing to pay for each Virtual Machine in this
		// Scale Set, in US Dollars; which must be greater than the current spot price.
		// If this bid price falls below the current spot price the Virtual Machines in
		// the Scale Set will be evicted using the eviction_policy.
		max_bid_price?: number

		// The name of the Virtual Machine Scale Set.
		name!: string

		// The Microsoft.Network API version used when creating networking resources in
		// the Network Interface Configurations for Virtual Machine Scale Set.
		network_api_version?: string

		// The number of fault domains that are used by this Virtual Machine Scale Set.
		platform_fault_domain_count!: number

		// The Priority of this Virtual Machine Scale Set.
		priority?: string

		// The ID of the Proximity Placement Group which the Virtual Machine should be assigned to.
		proximity_placement_group_id?: string

		// Whether `resilient virtual machine creation` is enabled.
		resilient_virtual_machine_creation_enabled?: bool

		// Whether `resilient virtual machine deletion` is enabled.
		resilient_virtual_machine_deletion_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether this Virtual Machine Scale Set should be limited to a Single
		// Placement Group, which means the number of instances will be capped at 100
		// Virtual Machines.
		single_placement_group?: bool

		// The name of the SKU to be used by this Virtual Machine Scale Set.
		sku_name?: string

		// The ID of an Image which each Virtual Machine in this Scale Set should be
		// based on. Possible Image ID types include `Image ID`s, `Shared Image ID`s,
		// `Shared Image Version ID`s, `Community Gallery Image ID`s, `Community
		// Gallery Image Version ID`s, `Shared Gallery Image ID`s and `Shared Gallery
		// Image Version ID`s.
		source_image_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Unique ID for the Orchestrated Virtual Machine Scale Set.
		unique_id?: string

		// How upgrades (e.g. changing the Image/SKU) should be performed to Virtual Machine Instances.
		upgrade_mode?: string

		// The Base64-Encoded User Data which should be used for this Virtual Machine Scale Set.
		user_data_base64?: string

		// Whether the Virtual Machines in this Scale Set should be strictly evenly
		// distributed across Availability Zones.
		zone_balance?: bool

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#additional_capabilities: close({
		// Whether the capacity to enable Data Disks of the `UltraSSD_LRS` Storage
		// Account type should be supported on this Virtual Machine Scale Set.
		ultra_ssd_enabled?: bool
	})

	#automatic_instance_repair: close({
		// The repair action that will be used for repairing unhealthy Virtual Machines in the scale set.
		action?: string

		// Whether the automatic instance repair should be enabled on this Virtual Machine Scale Set.
		enabled!: bool

		// Amount of time for which automatic repairs will be delayed. The grace period
		// starts right after the VM is found unhealthy. The time duration should be
		// specified in `ISO 8601` format (e.g. `PT10M` to `PT90M`).
		grace_period?: string
	})

	#boot_diagnostics: close({
		// The Primary/Secondary endpoint for the Azure Storage Account which should be
		// used to store Boot Diagnostics, including console output and screenshots
		// from the Hypervisor.
		storage_account_uri?: string
	})

	#data_disk: close({
		// The type of Caching which should be used for this Data Disk.
		caching!: string

		// The create option which should be used for this Data Disk. (FromImage should
		// only be used if the source image includes data disks).
		create_option?: string

		// The ID of the Disk Encryption Set which should be used to encrypt the Data Disk.
		disk_encryption_set_id?: string
		disk_iops_read_write?:   number
		disk_mbps_read_write?:   number

		// The size of the Data Disk which should be created.
		disk_size_gb?: number

		// The Logical Unit Number of the Data Disk, which must be unique within the Virtual Machine.
		lun?: number

		// The Type of Storage Account which should back this Data Disk.
		storage_account_type!: string

		// Whether Write Accelerator is enabled on the Data Disk.
		write_accelerator_enabled?: bool
	})

	#extension: close({
		protected_settings_from_key_vault?: matchN(1, [
			_#defs."/$defs/extension/$defs/protected_settings_from_key_vault",
			list.MaxItems(1) & [..._#defs."/$defs/extension/$defs/protected_settings_from_key_vault"],
		])

		// Whether the latest version of the Extension should be used at Deployment
		// Time, if one is available. This won't auto-update the extension on existing
		// installation.
		auto_upgrade_minor_version_enabled?: bool

		// An ordered list of Extension names which Virtual Machine Scale Set should
		// provision after VM creation.
		extensions_to_provision_after_vm_creation?: [...string]

		// Whether failures from the extension should be suppressed.
		failure_suppression_enabled?: bool

		// A value which, when different to the previous value can be used to force-run
		// the Extension even if the Extension Configuration hasn't changed.
		force_extension_execution_on_change?: string

		// The name for the Virtual Machine Scale Set Extension.
		name!: string

		// A JSON String which specifies Sensitive Settings (such as Passwords) for the Extension.
		protected_settings?: string

		// The Publisher of the Extension.
		publisher!: string

		// A JSON String which specifies Settings for the Extension.
		settings?: string

		// The Type of the Extension.
		type!: string

		// The version of the extension to use, available versions can be found using the Azure CLI.
		type_handler_version!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#network_interface: close({
		ip_configuration!: matchN(1, [
			_#defs."/$defs/network_interface/$defs/ip_configuration",
			list.MinItems(1) & [..._#defs."/$defs/network_interface/$defs/ip_configuration"],
		])
		accelerated_networking_enabled?: bool

		// The auxiliary mode used to enable network high-performance feature on Network
		// Virtual Appliances (NVAs). This feature offers competitive performance in
		// Connections Per Second (CPS) optimization, along with improvements to
		// handling large amounts of simultaneous connections.
		auxiliary_mode?: string

		// The SKU used for the network high-performance feature on Network Virtual Appliances (NVAs).
		auxiliary_sku?: string

		// A list of IP Addresses of DNS Servers which should be assigned to the Network Interface.
		dns_servers?: [...string]

		// The Name which should be used for this Network Interface.
		name!:                  string
		ip_forwarding_enabled?: bool

		// The ID of a Network Security Group which should be assigned to this Network Interface.
		network_security_group_id?: string

		// Whether this is the Primary IP Configuration.
		primary?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#os_disk: close({
		diff_disk_settings?: matchN(1, [
			_#defs."/$defs/os_disk/$defs/diff_disk_settings",
			list.MaxItems(1) & [..._#defs."/$defs/os_disk/$defs/diff_disk_settings"],
		])

		// The Type of Caching which should be used for the Internal OS Disk.
		caching!: string

		// The ID of the Disk Encryption Set which should be used to encrypt this OS Disk.
		disk_encryption_set_id?: string

		// The Size of the Internal OS Disk in GB, if you wish to vary from the size
		// used in the image this Virtual Machine Scale Set is sourced from.
		disk_size_gb?: number

		// The Type of Storage Account which should back the Internal OS Disk.
		storage_account_type!: string

		// Whether Write Accelerator is enabled on the OS Disk.
		write_accelerator_enabled?: bool
	})

	#os_profile: close({
		linux_configuration?: matchN(1, [
			_#defs."/$defs/os_profile/$defs/linux_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/os_profile/$defs/linux_configuration"],
		])
		windows_configuration?: matchN(1, [
			_#defs."/$defs/os_profile/$defs/windows_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/os_profile/$defs/windows_configuration"],
		])

		// The Base64-Encoded Custom Data which should be used for this Virtual Machine Scale Set.
		custom_data?: string
	})

	#plan: close({
		// The name of the Marketplace Image.
		name!: string

		// The product of the Marketplace Image.
		product!: string

		// The publisher of the Marketplace Image.
		publisher!: string
	})

	#priority_mix: close({
		// The base number of VMs of `Regular` priority that will be created before any
		// VMs of priority `Spot` are created.
		base_regular_count?: number

		// The desired percentage of VM instances that are of `Regular` priority after
		// the base count has been reached.
		regular_percentage_above_base?: number
	})

	#rolling_upgrade_policy: close({
		// Whether the Virtual Machine Scale Set should ignore the Azure Zone boundaries
		// when constructing upgrade batches.
		cross_zone_upgrades_enabled?: bool

		// The maximum percent of total Virtual Machine instances that will be upgraded
		// simultaneously by the rolling upgrade in one batch. As this is a maximum,
		// unhealthy instances in previous or future batches can cause the percentage
		// of instances in a batch to decrease to ensure higher reliability.
		max_batch_instance_percent!: number

		// The maximum percentage of the total Virtual Machine instances in the scale
		// set that can be simultaneously unhealthy, either as a result of being
		// upgraded, or by being found in an unhealthy state by the Virtual Machine
		// health checks before the rolling upgrade aborts. This constraint will be
		// checked before starting any batch.
		max_unhealthy_instance_percent!: number

		// The maximum percentage of upgraded Virtual Machine instances that can be
		// found to be in an unhealthy state. This check will happen after each batch
		// is upgraded. If this percentage is ever exceeded, the rolling update aborts.
		max_unhealthy_upgraded_instance_percent!: number

		// Create new Virtual Machines to upgrade the scale set, rather than updating
		// the existing Virtual Machines. Existing Virtual Machines will be deleted
		// once the new Virtual Machines are created for each batch.
		maximum_surge_instances_enabled?: bool

		// The wait time between completing the update for all Virtual Machines in one
		// batch and starting the next batch. The time duration should be specified in
		// ISO 8601 format.
		pause_time_between_batches!: string

		// Upgrade all unhealthy instances in a scale set before any healthy instances.
		prioritize_unhealthy_instances_enabled?: bool
	})

	#sku_profile: close({
		virtual_machine_size!: matchN(1, [
			_#defs."/$defs/sku_profile/$defs/virtual_machine_size",
			list.MaxItems(5) & list.MinItems(1) & [..._#defs."/$defs/sku_profile/$defs/virtual_machine_size"],
		])

		// The allocation strategy for the Virtual Machine Scale Set based on which the
		// VMs will be allocated.
		allocation_strategy!: string
	})

	#source_image_reference: close({
		// The offer of the image used to create the Virtual Machines.
		offer!: string

		// The publisher of the image used to create the Virtual Machines.
		publisher!: string

		// The SKU of the image used to create the Virtual Machines.
		sku!: string

		// The version of the image used to create the Virtual Machines.
		version!: string
	})

	#termination_notification: close({
		// Whether the termination notification should be enabled on this Virtual Machine Scale Set.
		enabled!: bool

		// Length of time (in minutes, between `5` and `15`) a notification to be sent
		// to the VM on the instance metadata server till the VM gets deleted. The time
		// duration should be specified in `ISO 8601` format.
		timeout?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/extension/$defs/protected_settings_from_key_vault": close({
		// The URL to the Key Vault Secret which stores the protected settings.
		secret_url!: string

		// The ID of the Key Vault.
		source_vault_id!: string
	})

	_#defs: "/$defs/network_interface/$defs/ip_configuration": close({
		public_ip_address?: matchN(1, [
			_#defs."/$defs/network_interface/$defs/ip_configuration/$defs/public_ip_address",
			[..._#defs."/$defs/network_interface/$defs/ip_configuration/$defs/public_ip_address"],
		])

		// A list of Backend Address Pools IDs from an Application Gateway which this
		// Virtual Machine Scale Set should be connected to.
		application_gateway_backend_address_pool_ids?: [...string]

		// A list of Application Security Group IDs which this Virtual Machine Scale Set
		// should be connected to.
		application_security_group_ids?: [...string]

		// A list of Backend Address Pools IDs from a Load Balancer which this Virtual
		// Machine Scale Set should be connected to.
		load_balancer_backend_address_pool_ids?: [...string]

		// The Name which should be used for this IP Configuration.
		name!: string

		// Whether this is the Primary IP Configuration for this Network Interface.
		primary?: bool

		// The ID of the Subnet which this IP Configuration should be connected to.
		subnet_id?: string

		// The Internet Protocol Version which should be used for this IP Configuration.
		version?: string
	})

	_#defs: "/$defs/network_interface/$defs/ip_configuration/$defs/public_ip_address": close({
		ip_tag?: matchN(1, [
			_#defs."/$defs/network_interface/$defs/ip_configuration/$defs/public_ip_address/$defs/ip_tag",
			[..._#defs."/$defs/network_interface/$defs/ip_configuration/$defs/public_ip_address/$defs/ip_tag"],
		])

		// The Prefix which should be used for the Domain Name Label for each Virtual Machine Instance.
		domain_name_label?: string

		// The Idle Timeout in Minutes for the Public IP Address.
		idle_timeout_in_minutes?: number

		// The Name of the Public IP Address Configuration.
		name!: string

		// The ID of the Public IP Address Prefix from where Public IP Addresses should be allocated.
		public_ip_prefix_id?: string

		// What Public IP Address SKU the Public IP Address should be provisioned as.
		sku_name?: string

		// The Internet Protocol Version which should be used for this public IP address.
		version?: string
	})

	_#defs: "/$defs/network_interface/$defs/ip_configuration/$defs/public_ip_address/$defs/ip_tag": close({
		// The IP Tag associated with the Public IP, such as `SQL` or `Storage`.
		tag!: string

		// The Type of IP Tag, such as `FirstPartyUsage`.
		type!: string
	})

	_#defs: "/$defs/os_disk/$defs/diff_disk_settings": close({
		// The Ephemeral Disk Settings for the OS Disk.
		option!: string

		// Where to store the Ephemeral Disk.
		placement?: string
	})

	_#defs: "/$defs/os_profile/$defs/linux_configuration": close({
		admin_ssh_key?: matchN(1, [
			_#defs."/$defs/os_profile/$defs/linux_configuration/$defs/admin_ssh_key",
			[..._#defs."/$defs/os_profile/$defs/linux_configuration/$defs/admin_ssh_key"],
		])
		secret?: matchN(1, [
			_#defs."/$defs/os_profile/$defs/linux_configuration/$defs/secret",
			[..._#defs."/$defs/os_profile/$defs/linux_configuration/$defs/secret"],
		])

		// The Password which should be used for the local-administrator on this Virtual Machine.
		admin_password?: string

		// The username of the local administrator on each Virtual Machine Scale Set instance.
		admin_username!: string

		// The prefix which should be used for the name of the Virtual Machines in this
		// Scale Set. If the value of the name field is not a valid
		// `computer_name_prefix`, then you must specify `computer_name_prefix`.
		computer_name_prefix?: string

		// When an `admin_password` is specified `disable_password_authentication` must be set to `false`.
		disable_password_authentication?: bool

		// The mode of VM Guest Patching for the Virtual Machines that are associated to
		// the Virtual Machine Scale Set.
		patch_assessment_mode?: string

		// The mode of in-guest patching of this Linux Virtual Machine. For more
		// information on patch modes see the [product
		// documentation](https://learn.microsoft.com/azure/virtual-machines/automatic-vm-guest-patching#patch-orchestration-modes).
		patch_mode?: string

		// Whether the Azure VM Agent should be provisioned on each Virtual Machine in the Scale Set.
		provision_vm_agent?: bool
	})

	_#defs: "/$defs/os_profile/$defs/linux_configuration/$defs/admin_ssh_key": close({
		// The Public Key which should be used for authentication, which needs to be in
		// `ssh-rsa` format with at least 2048-bit or in `ssh-ed25519` format.
		public_key!: string

		// The Username for which this Public SSH Key should be configured.
		username!: string
	})

	_#defs: "/$defs/os_profile/$defs/linux_configuration/$defs/secret": close({
		certificate!: matchN(1, [
			_#defs."/$defs/os_profile/$defs/linux_configuration/$defs/secret/$defs/certificate",
			list.MinItems(1) & [..._#defs."/$defs/os_profile/$defs/linux_configuration/$defs/secret/$defs/certificate"],
		])

		// The ID of the Key Vault.
		key_vault_id!: string
	})

	_#defs: "/$defs/os_profile/$defs/linux_configuration/$defs/secret/$defs/certificate": close({
		// The Secret URL of a Key Vault Certificate.
		url!: string
	})

	_#defs: "/$defs/os_profile/$defs/windows_configuration": close({
		additional_unattend_content?: matchN(1, [
			_#defs."/$defs/os_profile/$defs/windows_configuration/$defs/additional_unattend_content",
			[..._#defs."/$defs/os_profile/$defs/windows_configuration/$defs/additional_unattend_content"],
		])
		secret?: matchN(1, [
			_#defs."/$defs/os_profile/$defs/windows_configuration/$defs/secret",
			[..._#defs."/$defs/os_profile/$defs/windows_configuration/$defs/secret"],
		])
		winrm_listener?: matchN(1, [
			_#defs."/$defs/os_profile/$defs/windows_configuration/$defs/winrm_listener",
			[..._#defs."/$defs/os_profile/$defs/windows_configuration/$defs/winrm_listener"],
		])

		// The Password which should be used for the local-administrator on this Virtual Machine.
		admin_password!: string

		// The username of the local administrator on each Virtual Machine Scale Set instance.
		admin_username!:            string
		automatic_updates_enabled?: bool

		// The prefix which should be used for the name of the Virtual Machines in this
		// Scale Set. If the value of the `name` field is not a valid
		// `computer_name_prefix`, then you must specify `computer_name_prefix`.
		computer_name_prefix?: string

		// Whether the VM should be patched without requiring a reboot. For more
		// information about hot patching see the [product
		// documentation](https://learn.microsoft.com/azure/automanage/automanage-hotpatch).
		hotpatching_enabled?: bool

		// The mode of VM Guest Patching for the Virtual Machines that are associated to
		// the Virtual Machine Scale Set.
		patch_assessment_mode?: string

		// The mode of in-guest patching of this Windows Virtual Machine. For more
		// information on patch modes see the [product
		// documentation](https://learn.microsoft.com/azure/virtual-machines/automatic-vm-guest-patching#patch-orchestration-modes).
		patch_mode?: string

		// Whether the Azure VM Agent should be provisioned on each Virtual Machine in the Scale Set.
		provision_vm_agent?: bool

		// The time zone of the Virtual Machine.
		timezone?: string
	})

	_#defs: "/$defs/os_profile/$defs/windows_configuration/$defs/additional_unattend_content": close({
		// The XML formatted content that is added to the unattend.xml file for the
		// specified path and component.
		content!: string

		// The name of the setting to which the content applies.
		setting!: string
	})

	_#defs: "/$defs/os_profile/$defs/windows_configuration/$defs/secret": close({
		certificate!: matchN(1, [
			_#defs."/$defs/os_profile/$defs/windows_configuration/$defs/secret/$defs/certificate",
			list.MinItems(1) & [
				..._#defs."/$defs/os_profile/$defs/windows_configuration/$defs/secret/$defs/certificate"
			],
		])

		// The ID of the Key Vault.
		key_vault_id!: string
	})

	_#defs: "/$defs/os_profile/$defs/windows_configuration/$defs/secret/$defs/certificate": close({
		// The certificate store on the Virtual Machine where the certificate should be added.
		store!: string

		// The Secret URL of a Key Vault Certificate.
		url!: string
	})

	_#defs: "/$defs/os_profile/$defs/windows_configuration/$defs/winrm_listener": close({
		// The secret URL of a Key Vault Certificate, which must be specified when
		// `protocol` is set to `Https`.
		certificate_url?: string

		// The protocol of the listener.
		protocol!: string
	})

	_#defs: "/$defs/sku_profile/$defs/virtual_machine_size": close({
		// The name of the VM SKU which should be used for this Virtual Machine Scale
		// Set, such as `Standard_B1ls` or `Standard_B2s`.
		name!: string

		// The priority rank of the VM size. Lower values represent higher priority.
		rank?: number
	})
}
