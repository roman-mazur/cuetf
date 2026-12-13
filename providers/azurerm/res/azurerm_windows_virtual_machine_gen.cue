package res

import "list"

azurerm_windows_virtual_machine: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_windows_virtual_machine")
	close({
		additional_capabilities?: matchN(1, [#additional_capabilities, list.MaxItems(1) & [...#additional_capabilities]])
		additional_unattend_content?: matchN(1, [#additional_unattend_content, [...#additional_unattend_content]])
		boot_diagnostics?:            matchN(1, [#boot_diagnostics, list.MaxItems(1) & [...#boot_diagnostics]])
		gallery_application?:         matchN(1, [#gallery_application, list.MaxItems(100) & [...#gallery_application]])
		identity?:                    matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		os_disk!:                     matchN(1, [#os_disk, list.MaxItems(1) & list.MinItems(1) & [...#os_disk]])
		os_image_notification?:  matchN(1, [#os_image_notification, list.MaxItems(1) & [...#os_image_notification]])
		plan?:                   matchN(1, [#plan, list.MaxItems(1) & [...#plan]])
		secret?:                 matchN(1, [#secret, [...#secret]])
		source_image_reference?: matchN(1, [#source_image_reference, list.MaxItems(1) & [...#source_image_reference]])
		termination_notification?: matchN(1, [
			#termination_notification,
			list.MaxItems(1) & [...#termination_notification],
		])
		timeouts?:       #timeouts
		winrm_listener?: matchN(1, [#winrm_listener, [...#winrm_listener]])

		// The Password which should be used for the local-administrator on this Virtual Machine.
		admin_password?: string

		// The username of the local administrator used for the Virtual Machine.
		admin_username?: string

		// Whether Extension Operations should be allowed on this Virtual Machine.
		allow_extension_operations?: bool

		// Whether Automatic Updates are Enabled for the Windows Virtual Machine.
		automatic_updates_enabled?: bool

		// The ID of the Availability Set in which the Virtual Machine should exist.
		availability_set_id?: string

		// Whether to skip platform scheduled patching when a user schedule is associated with the VM.
		bypass_platform_safety_checks_on_user_schedule_enabled?: bool

		// The ID of the Capacity Reservation Group which the Virtual Machine should be allocated to.
		capacity_reservation_group_id?: string

		// The Hostname which should be used for this Virtual Machine. If the value of
		// the `name` field is not a valid `computer_name`, then you must specify
		// `computer_name`.
		computer_name?: string

		// The Base64-Encoded Custom Data which should be used for this Virtual Machine.
		custom_data?: string

		// The ID of a Dedicated Host Group that this Windows Virtual Machine should be run within.
		dedicated_host_group_id?: string

		// The ID of a Dedicated Host where this machine should be run on.
		dedicated_host_id?: string

		// The Disk Controller Type used for this Virtual Machine.
		disk_controller_type?: string

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// Whether all of the disks (including the temp disk) attached to this Virtual
		// Machine should be encrypted by enabling Encryption at Host.
		encryption_at_host_enabled?: bool

		// What should happen when the Virtual Machine is evicted for price reasons when
		// using a Spot instance.
		eviction_policy?: string

		// The duration allocated for all extensions to start. The time duration should
		// be between 15 minutes and 120 minutes (inclusive) and should be specified in
		// ISO 8601 format.
		extensions_time_budget?: string

		// Whether the VM should be patched without requiring a reboot. For more
		// information about hot patching see the [product
		// documentation](https://learn.microsoft.com/azure/automanage/automanage-hotpatch).
		hotpatching_enabled?: bool
		id?:                  string

		// The type of on-premise license (also known as [Azure Hybrid Use
		// Benefit](https://learn.microsoft.com/windows-server/get-started/azure-hybrid-benefit))
		// which should be used for this Virtual Machine.
		license_type?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The maximum price you're willing to pay for this Virtual Machine, in US
		// Dollars; which must be greater than the current spot price. If this bid
		// price falls below the current spot price the Virtual Machine will be evicted
		// using the `eviction_policy`.
		max_bid_price?: number

		// The name of the Windows Virtual Machine.
		name!: string

		// A list of Network Interface IDs which should be attached to this Virtual
		// Machine. The first Network Interface ID in this list will be the Primary
		// Network Interface on the Virtual Machine.
		network_interface_ids!: [...string]

		// The ID of an existing Managed Disk to use as the OS Disk for this Windows Virtual Machine.
		os_managed_disk_id?: string

		// The mode of VM Guest Patching for the Virtual Machine.
		patch_assessment_mode?: string

		// The mode of in-guest patching to this Windows Virtual Machine. For more
		// information on patch modes see the [product
		// documentation](https://learn.microsoft.com/azure/virtual-machines/automatic-vm-guest-patching#patch-orchestration-modes).
		patch_mode?: string

		// The Platform Fault Domain in which this Windows Virtual Machine should be created.
		platform_fault_domain?: number

		// The priority of this Virtual Machine.
		priority?: string

		// The Primary Private IP Address assigned to this Virtual Machine.
		private_ip_address?: string

		// A list of Private IP Addresses assigned to this Virtual Machine.
		private_ip_addresses?: [...string]

		// Whether the Azure VM Agent should be provisioned on this Virtual Machine.
		provision_vm_agent?: bool

		// The ID of the Proximity Placement Group which the Virtual Machine should be assigned to.
		proximity_placement_group_id?: string

		// The Primary Public IP Address assigned to this Virtual Machine.
		public_ip_address?: string

		// A list of the Public IP Addresses assigned to this Virtual Machine.
		public_ip_addresses?: [...string]

		// The reboot setting for platform scheduled patching.
		reboot_setting?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether Secure Boot and Trusted Launch is enabled for the Virtual Machine.
		secure_boot_enabled?: bool

		// The SKU which should be used for this Virtual Machine, such as `Standard_D4_v5`.
		size!: string

		// The ID of the Image which this Virtual Machine should be created from.
		// Possible Image ID types include `Image ID`s, `Shared Image ID`s, `Shared
		// Image Version ID`s, `Community Gallery Image ID`s, `Community Gallery Image
		// Version ID`s, `Shared Gallery Image ID`s and `Shared Gallery Image Version
		// ID`s.
		source_image_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Time Zone which should be used by the Virtual Machine.
		timezone?: string

		// The Base64-Encoded User Data which should be used for this Virtual Machine.
		user_data?: string

		// A 128-bit identifier which uniquely identifies this Virtual Machine.
		virtual_machine_id?: string

		// The Orchestrated Virtual Machine Scale Set that this Virtual Machine should be created within.
		virtual_machine_scale_set_id?: string

		// Whether Virtual Machine Agent Platform Updates are `enabled` on this Virtual Machine.
		vm_agent_platform_updates_enabled?: bool

		// Whether vTPM (virtual Trusted Platform Module) and Trusted Launch is enabled
		// for the Virtual Machine.
		vtpm_enabled?: bool

		// The availability zone to deploy to.
		zone?: string
	})

	#additional_capabilities: close({
		// Whether to enable the hibernation capability.
		hibernation_enabled?: bool

		// Whether the capacity to enable Data Disks of the `UltraSSD_LRS` Storage
		// Account type should be supported on this Virtual Machine.
		ultra_ssd_enabled?: bool
	})

	#additional_unattend_content: close({
		// The XML formatted content that is added to the unattend.xml file for the
		// specified path and component.
		content!: string

		// The name of the setting to which the content applies.
		setting!: string
	})

	#boot_diagnostics: close({
		// The Primary/Secondary endpoint for the Azure Storage Account which should be
		// used to store Boot Diagnostics, including console output and screenshots
		// from the Hypervisor.
		storage_account_uri?: string
	})

	#gallery_application: close({
		// Whether the version will be automatically updated for the VM when a new
		// Gallery Application Version is available in PIR/SIG.
		automatic_upgrade_enabled?: bool

		// The URI to an Azure Blob that will replace the default configuration for the package if provided.
		configuration_blob_uri?: string

		// The order in which the packages have to be installed.
		order?: number

		// A passthrough value for more generic context. This field can be any valid `string` value.
		tag?: string

		// Whether any failure for any operation in the VmApplication will fail the deployment of the VM.
		treat_failure_as_deployment_failure_enabled?: bool

		// The Gallery Application Version resource ID.
		version_id!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#os_disk: close({
		diff_disk_settings?: matchN(1, [
			_#defs."/$defs/os_disk/$defs/diff_disk_settings",
			list.MaxItems(1) & [..._#defs."/$defs/os_disk/$defs/diff_disk_settings"],
		])

		// The Type of Caching which should be used for the Internal OS Disk.
		caching!: string

		// The ID of the Disk Encryption Set which should be used to Encrypt this OS Disk.
		disk_encryption_set_id?: string

		// The Size of the Internal OS Disk in GB, if you wish to vary from the size
		// used in the image this Virtual Machine is sourced from.
		disk_size_gb?: number

		// The ID of the OS disk.
		id?: string

		// The name which should be used for the Internal OS Disk.
		name?: string

		// The ID of the Disk Encryption Set which should be used to Encrypt this OS
		// Disk when the Virtual Machine is a Confidential VM.
		secure_vm_disk_encryption_set_id?: string

		// Encryption Type when the Virtual Machine is a Confidential VM.
		security_encryption_type?: string

		// The Type of Storage Account which should back the Internal OS Disk.
		storage_account_type?: string

		// Whether Write Accelerator should be Enabled for this OS Disk.
		write_accelerator_enabled?: bool
	})

	#os_image_notification: close({
		// Length of time a notification to be sent to the VM on the instance metadata
		// server till the VM gets OS upgraded.
		timeout?: string
	})

	#plan: close({
		// The name of the Marketplace Image.
		name!: string

		// The product of the Marketplace Image.
		product!: string

		// The publisher of the Marketplace Image.
		publisher!: string
	})

	#secret: close({
		certificate!: matchN(1, [
			_#defs."/$defs/secret/$defs/certificate",
			list.MinItems(1) & [..._#defs."/$defs/secret/$defs/certificate"],
		])

		// The ID of the Key Vault.
		key_vault_id!: string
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
		// Whether the termination notification should be enabled on this Virtual Machine.
		enabled!: bool

		// Length of time (in minutes, between `5` and `15`) a notification to be sent
		// to the VM on the instance metadata server till the VM gets deleted. The time
		// duration should be specified in ISO 8601 format.
		timeout?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#winrm_listener: close({
		// The Secret URL of a Key Vault Certificate, which must be specified when
		// `protocol` is set to `Https`.
		certificate_url?: string

		// The protocol of listener.
		protocol!: string
	})

	_#defs: "/$defs/os_disk/$defs/diff_disk_settings": close({
		// The Ephemeral Disk Settings for the OS Disk.
		option!: string

		// Where to store the Ephemeral Disk.
		placement?: string
	})

	_#defs: "/$defs/secret/$defs/certificate": close({
		// The certificate store on the Virtual Machine where the certificate should be added.
		store!: string

		// The Secret URL of a Key Vault Certificate.
		url!: string
	})
}
