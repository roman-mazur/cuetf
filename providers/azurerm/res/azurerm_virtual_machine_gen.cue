package res

import "list"

azurerm_virtual_machine: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine")
	close({
		additional_capabilities?: matchN(1, [#additional_capabilities, list.MaxItems(1) & [...#additional_capabilities]])
		boot_diagnostics?: matchN(1, [#boot_diagnostics, list.MaxItems(1) & [...#boot_diagnostics]])
		identity?:         matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		os_profile?:       matchN(1, [#os_profile, list.MaxItems(1) & [...#os_profile]])
		os_profile_linux_config?: matchN(1, [#os_profile_linux_config, list.MaxItems(1) & [...#os_profile_linux_config]])
		os_profile_secrets?: matchN(1, [#os_profile_secrets, [...#os_profile_secrets]])
		os_profile_windows_config?: matchN(1, [
			#os_profile_windows_config,
			list.MaxItems(1) & [...#os_profile_windows_config],
		])
		plan?:              matchN(1, [#plan, list.MaxItems(1) & [...#plan]])
		storage_data_disk?: matchN(1, [#storage_data_disk, [...#storage_data_disk]])
		storage_image_reference?: matchN(1, [#storage_image_reference, list.MaxItems(1) & [...#storage_image_reference]])
		storage_os_disk!: matchN(1, [#storage_os_disk, list.MaxItems(1) & list.MinItems(1) & [...#storage_os_disk]])
		timeouts?:        #timeouts

		// The ID of the Availability Set in which the Virtual Machine should exist.
		availability_set_id?: string

		// Whether the Data Disks (either the Managed Disks / VHD Blobs) should be
		// deleted when the Virtual Machine is destroyed.
		delete_data_disks_on_termination?: bool

		// Whether the OS Disk (either the Managed Disk / VHD Blob) should be deleted
		// when the Virtual Machine is destroyed.
		delete_os_disk_on_termination?: bool
		id?:                            string

		// The BYOL Type for this Virtual Machine. This is only applicable to Windows Virtual Machines.
		license_type?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Virtual Machine.
		name!: string

		// A list of Network Interface IDs which should be associated with the Virtual Machine.
		network_interface_ids!: [...string]

		// The ID of the Network Interface (which must be attached to the Virtual
		// Machine) which should be the Primary Network Interface for this Virtual
		// Machine.
		primary_network_interface_id?: string

		// The ID of the Proximity Placement Group to which this Virtual Machine should be assigned.
		proximity_placement_group_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The [size of the Virtual
		// Machine](https://learn.microsoft.com/azure/virtual-machines/sizes-general).
		// See also [Azure VM Naming
		// Conventions](https://learn.microsoft.com/azure/virtual-machines/vm-naming-conventions).
		vm_size!: string

		// A list of a single item of the Availability Zone which the Virtual Machine
		// should be allocated in.
		zones?: [...string]
	})

	#additional_capabilities: close({
		// Whether Ultra SSD disk should be enabled for this Virtual Machine.
		ultra_ssd_enabled!: bool
	})

	#boot_diagnostics: close({
		// Whether Boot Diagnostics should be enabled for this Virtual Machine.
		enabled!: bool

		// The Storage Account's Blob Endpoint which should hold the Virtual Machine's diagnostic files.
		storage_uri!: string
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

	#os_profile: close({
		// (Optional for Windows, Optional for Linux) The password associated with the
		// local administrator account.
		admin_password?: string

		// The name of the local administrator account.
		admin_username!: string

		// The name of the Virtual Machine.
		computer_name!: string

		// The custom data to supply to the machine. On Linux-based systems, this can be
		// used as a cloud-init script. On other systems, this will be copied as a file
		// on disk. Internally, Terraform will base64 encode this value before sending
		// it to the API. The maximum length of the binary array is 65535 bytes.
		custom_data?: string
	})

	#os_profile_linux_config: close({
		ssh_keys?: matchN(1, [
			_#defs."/$defs/os_profile_linux_config/$defs/ssh_keys",
			[..._#defs."/$defs/os_profile_linux_config/$defs/ssh_keys"],
		])

		// Whether password authentication should be disabled. If set to `false`, an
		// `admin_password` must be specified.
		disable_password_authentication!: bool
	})

	#os_profile_secrets: close({
		vault_certificates?: matchN(1, [
			_#defs."/$defs/os_profile_secrets/$defs/vault_certificates",
			[..._#defs."/$defs/os_profile_secrets/$defs/vault_certificates"],
		])

		// The ID of the Key Vault to use.
		source_vault_id!: string
	})

	#os_profile_windows_config: close({
		additional_unattend_config?: matchN(1, [
			_#defs."/$defs/os_profile_windows_config/$defs/additional_unattend_config",
			[..._#defs."/$defs/os_profile_windows_config/$defs/additional_unattend_config"],
		])
		winrm?: matchN(1, [
			_#defs."/$defs/os_profile_windows_config/$defs/winrm",
			[..._#defs."/$defs/os_profile_windows_config/$defs/winrm"],
		])

		// Whether automatic updates are enabled on this Virtual Machine.
		enable_automatic_upgrades?: bool

		// Whether the Azure Virtual Machine Guest Agent should be installed on this Virtual Machine.
		provision_vm_agent?: bool

		// The time zone of the Virtual Machine, [the possible values are defined
		// here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/).
		timezone?: string
	})

	#plan: close({
		// The name of the image from the marketplace.
		name!: string

		// The product of the image from the marketplace.
		product!: string

		// The publisher of the image.
		publisher!: string
	})

	#storage_data_disk: close({
		// The caching requirements for the Data Disk.
		caching?: string

		// How the data disk should be created.
		create_option!: string

		// The size of the data disk in gigabytes.
		disk_size_gb?: number

		// The logical unit number of the data disk. This needs to be unique within all
		// the Data Disks on the Virtual Machine.
		lun!: number

		// The ID of an Existing Managed Disk which should be attached to this Virtual
		// Machine. When this field is set `create_option` must be set to `Attach`.
		managed_disk_id?: string

		// The type of Managed Disk to create.
		managed_disk_type?: string

		// The name of the Data Disk.
		name!: string

		// The URI of the VHD file backing this Unmanaged Data Disk.
		vhd_uri?: string

		// Whether Write Accelerator is enabled on the disk. This can only be enabled on
		// `Premium_LRS` Managed Disks with no caching and [M-Series
		// VMs](https://learn.microsoft.com/azure/virtual-machines/workloads/sap/how-to-enable-write-accelerator).
		write_accelerator_enabled?: bool
	})

	#storage_image_reference: close({
		// The ID of the Custom Image which the Virtual Machine should be created from.
		id?: string

		// The offer of the image used to create the Virtual Machine.
		offer?: string

		// The publisher of the image used to create the Virtual Machine.
		publisher?: string

		// The SKU of the image used to create the Virtual Machine.
		sku?: string

		// The version of the image used to create the Virtual Machine.
		version?: string
	})

	#storage_os_disk: close({
		// The caching requirements for the OS Disk.
		caching?: string

		// How the OS Disk should be created.
		create_option!: string

		// The size of the OS Disk in gigabytes.
		disk_size_gb?: number

		// The Image URI in the format `publisherName:offer:skus:version`. This field
		// can also specify the [VHD
		// URI](https://learn.microsoft.com/azure/virtual-machines/linux/tutorial-custom-images)
		// of a custom VM image to clone. When cloning a Custom (Unmanaged) Disk Image
		// the `os_type` field must be set.
		image_uri?: string

		// The ID of an existing Managed Disk which should be attached as the OS Disk of
		// this Virtual Machine. If this is set then the `create_option` must be set to
		// `Attach`.
		managed_disk_id?: string

		// The type of Managed Disk which should be created.
		managed_disk_type?: string

		// The name of the OS Disk.
		name!: string

		// The Operating System on the OS Disk.
		os_type?: string

		// The URI of the VHD file backing this Unmanaged OS Disk.
		vhd_uri?: string

		// Whether Write Accelerator is enabled on the disk. This can only be enabled on
		// `Premium_LRS` Managed Disks with no caching and [M-Series
		// VMs](https://learn.microsoft.com/azure/virtual-machines/workloads/sap/how-to-enable-write-accelerator).
		write_accelerator_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/os_profile_linux_config/$defs/ssh_keys": close({
		key_data!: string

		// The path of the destination file on the Virtual Machine.
		path!: string
	})

	_#defs: "/$defs/os_profile_secrets/$defs/vault_certificates": close({
		// The certificate store on the Virtual Machine where the certificate should be
		// added to, such as `My`.
		certificate_store?: string

		// The ID of the Key Vault Secret.
		certificate_url!: string
	})

	_#defs: "/$defs/os_profile_windows_config/$defs/additional_unattend_config": close({
		// The name of the component to configure with the added content. The only
		// allowable value is `Microsoft-Windows-Shell-Setup`.
		component!: string

		// The base-64 encoded XML formatted content that is added to the unattend.xml
		// file for the specified path and component.
		content!: string

		// The name of the pass that the content applies to. The only allowable value is `oobeSystem`.
		pass!: string

		// The name of the setting to which the content applies.
		setting_name!: string
	})

	_#defs: "/$defs/os_profile_windows_config/$defs/winrm": close({
		// The ID of the Key Vault Secret which contains the encrypted Certificate which
		// should be installed on the Virtual Machine. This certificate must also be
		// specified in the `vault_certificates` block within the `os_profile_secrets`
		// block.
		certificate_url?: string

		// The protocol of the listener.
		protocol!: string
	})
}
