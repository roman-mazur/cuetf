package res

import "list"

azurerm_virtual_machine_scale_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_scale_set")
	close({
		boot_diagnostics?: matchN(1, [#boot_diagnostics, list.MaxItems(1) & [...#boot_diagnostics]])
		extension?:        matchN(1, [#extension, [...#extension]])
		identity?:         matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		network_profile!:  matchN(1, [#network_profile, list.MinItems(1) & [...#network_profile]])
		os_profile!:       matchN(1, [#os_profile, list.MaxItems(1) & list.MinItems(1) & [...#os_profile]])
		os_profile_linux_config?: matchN(1, [#os_profile_linux_config, list.MaxItems(1) & [...#os_profile_linux_config]])
		os_profile_secrets?: matchN(1, [#os_profile_secrets, [...#os_profile_secrets]])
		os_profile_windows_config?: matchN(1, [
			#os_profile_windows_config,
			list.MaxItems(1) & [...#os_profile_windows_config],
		])
		plan?:                   matchN(1, [#plan, list.MaxItems(1) & [...#plan]])
		rolling_upgrade_policy?: matchN(1, [#rolling_upgrade_policy, list.MaxItems(1) & [...#rolling_upgrade_policy]])
		sku!:                    matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		storage_profile_data_disk?: matchN(1, [#storage_profile_data_disk, [...#storage_profile_data_disk]])
		storage_profile_image_reference?: matchN(1, [
			#storage_profile_image_reference,
			list.MaxItems(1) & [...#storage_profile_image_reference],
		])
		storage_profile_os_disk!: matchN(1, [
			#storage_profile_os_disk,
			list.MaxItems(1) & list.MinItems(1) & [...#storage_profile_os_disk],
		])
		timeouts?: #timeouts

		// Automatic OS patches can be applied by Azure to your scaleset. This is
		// particularly useful when `upgrade_policy_mode` is set to `Rolling`.
		automatic_os_upgrade?: bool

		// The eviction policy for Virtual Machines in this Scale Set.
		eviction_policy?: string

		// The identifier for the load balancer health probe.
		health_probe_id?: string
		id?:              string

		// The Windows OS license type.
		license_type?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Virtual Machine Scale Set resource.
		name!: string

		// Whether the Virtual Machine Scale Set should be overprovisioned.
		overprovision?: bool

		// The priority for the Virtual Machines in the Scale Set.
		priority?: string

		// The ID of the Proximity Placement Group to which this Virtual Machine should be assigned.
		proximity_placement_group_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the scale set is limited to a single placement group with a maximum
		// size of 100 Virtual Machines. If set to false, Managed Disks must be used.
		// See
		// [documentation](https://learn.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-placement-groups)
		// for more information.
		single_placement_group?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The mode of an upgrade to Virtual Machines in the scale set. When choosing
		// `Rolling`, you will need to set a health probe.
		upgrade_policy_mode!: string

		// A list of Availability Zones to spread the Virtual Machines over.
		zones?: [...string]
	})

	#boot_diagnostics: close({
		// Whether to enable boot diagnostics for the Virtual Machine.
		enabled?: bool

		// Blob endpoint for the Storage Account to hold the Virtual Machine's
		// diagnostic files. This must be the root of a Storage Account, and not a
		// Storage Container.
		storage_uri!: string
	})

	#extension: close({
		// Whether to use the latest minor version available.
		auto_upgrade_minor_version?: bool

		// The name of the extension.
		name!: string

		// The protected_settings passed to the extension, like settings, these are
		// specified as a JSON object in a string.
		protected_settings?: string

		// A dependency array of extensions required to be executed before, the array
		// stores the name of each extension.
		provision_after_extensions?: [...string]

		// The publisher of the extension, available publishers can be found by using the Azure CLI.
		publisher!: string

		// The settings passed to the extension, these are specified as a JSON object in a string.
		settings?: string

		// The type of extension, available types for a publisher can be found using the Azure CLI.
		type!: string

		// The version of the extension to use, available versions can be found using the Azure CLI.
		type_handler_version!: string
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

	#network_profile: close({
		dns_settings?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/dns_settings",
			list.MaxItems(1) & [..._#defs."/$defs/network_profile/$defs/dns_settings"],
		])
		ip_configuration!: matchN(1, [
			_#defs."/$defs/network_profile/$defs/ip_configuration",
			list.MinItems(1) & [..._#defs."/$defs/network_profile/$defs/ip_configuration"],
		])

		// Whether to enable accelerated networking.
		accelerated_networking?: bool

		// Whether IP forwarding is enabled on this NIC.
		ip_forwarding?: bool

		// The name of the network interface configuration.
		name!: string

		// The identifier for the Network Security Group.
		network_security_group_id?: string

		// Whether network interfaces created from the network interface configuration
		// will be the primary NIC of the VM.
		primary!: bool
	})

	#os_profile: close({
		// The administrator password to use for all the instances of Virtual Machines in a scale set.
		admin_password?: string

		// The administrator account name to use for all the instances of Virtual Machines in the scale set.
		admin_username!: string

		// The computer name prefix for all of the Virtual Machines in the scale set.
		// Computer name prefixes must be 1 to 9 characters long for windows images and
		// 1 - 58 for Linux.
		computer_name_prefix!: string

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

		// Whether password authentication should be disabled.
		disable_password_authentication?: bool
	})

	#os_profile_secrets: close({
		vault_certificates?: matchN(1, [
			_#defs."/$defs/os_profile_secrets/$defs/vault_certificates",
			[..._#defs."/$defs/os_profile_secrets/$defs/vault_certificates"],
		])

		// The Key Vault to use.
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

		// Whether Virtual Machines in the scale set are enabled for automatic updates.
		enable_automatic_upgrades?: bool

		// Whether Virtual Machine agent should be provisioned on the Virtual Machines in the scale set.
		provision_vm_agent?: bool
	})

	#plan: close({
		// The name of the image from the marketplace.
		name!: string

		// The product of the image from the marketplace.
		product!: string

		// The publisher of the image.
		publisher!: string
	})

	#rolling_upgrade_policy: close({
		// The maximum percent of total Virtual Machine instances that will be upgraded
		// simultaneously by the rolling upgrade in one batch. As this is a maximum,
		// unhealthy instances in previous or future batches can cause the percentage
		// of instances in a batch to decrease to ensure higher reliability.
		max_batch_instance_percent?: number

		// The maximum percentage of the total Virtual Machine instances in the scale
		// set that can be simultaneously unhealthy, either as a result of being
		// upgraded, or by being found in an unhealthy state by the Virtual Machine
		// health checks before the rolling upgrade aborts. This constraint will be
		// checked before starting any batch.
		max_unhealthy_instance_percent?: number

		// The maximum percentage of upgraded Virtual Machine instances that can be
		// found to be in an unhealthy state. This check will happen after each batch
		// is upgraded. If this percentage is ever exceeded, the rolling update aborts.
		max_unhealthy_upgraded_instance_percent?: number

		// The wait time between completing the update for all Virtual Machines in one
		// batch and starting the next batch. The time duration should be specified in
		// ISO 8601 format for duration
		// (<https://en.wikipedia.org/wiki/ISO_8601#Durations>).
		pause_time_between_batches?: string
	})

	#sku: close({
		// The number of Virtual Machines in the scale set.
		capacity!: number

		// The size of Virtual Machines in a scale set.
		name!: string

		// The tier of Virtual Machines in a scale set.
		tier?: string
	})

	#storage_profile_data_disk: close({
		// The caching requirements.
		caching?: string

		// How the data disk should be created.
		create_option!: string

		// The size of the disk in GB. This element is required when creating an empty disk.
		disk_size_gb?: number

		// The Logical Unit Number of the disk in each Virtual Machine in the scale set.
		lun!: number

		// The type of Managed Disk to create.
		managed_disk_type?: string
	})

	#storage_profile_image_reference: close({
		// The ID of the (custom) image to use to create the Virtual Machine Scale Set,
		// as in the [example
		// below](#example-of-storage_profile_image_reference-with-id).
		id?: string

		// The offer of the image used to create the Virtual Machines.
		offer?: string

		// The publisher of the image used to create the Virtual Machines.
		publisher?: string

		// The SKU of the image used to create the Virtual Machines.
		sku?: string

		// The version of the image used to create the Virtual Machines.
		version?: string
	})

	#storage_profile_os_disk: close({
		// The caching requirements.
		caching?: string

		// How the Virtual Machine should be created.
		create_option!: string

		// The blob URI for user image. A Virtual Machine Scale Set creates an os disk
		// in the same container as the user image. Updating the osDisk image causes
		// the existing disk to be deleted and a new one created with the new image. If
		// the VM scale set is in Manual upgrade mode then the Virtual Machines are not
		// updated until they have manualUpgrade applied to them. When setting this
		// field `os_type` needs to be specified.
		image?: string

		// The type of Managed Disk to create. Value you must be either `Standard_LRS`,
		// `StandardSSD_LRS` or `Premium_LRS`.
		managed_disk_type?: string

		// The disk name.
		name?: string

		// The operating system Type.
		os_type?: string

		// The VHD URI.
		vhd_containers?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/network_profile/$defs/dns_settings": close({
		// An array of DNS servers.
		dns_servers!: [...string]
	})

	_#defs: "/$defs/network_profile/$defs/ip_configuration": close({
		public_ip_address_configuration?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/ip_configuration/$defs/public_ip_address_configuration",
			list.MaxItems(1) & [
				..._#defs."/$defs/network_profile/$defs/ip_configuration/$defs/public_ip_address_configuration"
			],
		])

		// An array of references to backend address pools of Application Gateways. A
		// scale set can reference backend address pools of multiple Application
		// Gateways. Multiple scale sets can use the same Application Gateway.
		application_gateway_backend_address_pool_ids?: [...string]
		application_security_group_ids?:               [...string]

		// An array of references to backend address pools of load balancers. A scale
		// set can reference backend address pools of one public and one internal load
		// balancer. Multiple scale sets cannot use the same load balancer.
		load_balancer_backend_address_pool_ids?: [...string]

		// An array of references to inbound NAT pools for load balancers. A scale set
		// can reference inbound NAT pools of one public and one internal load
		// balancer. Multiple scale sets cannot use the same load balancer.
		load_balancer_inbound_nat_rules_ids?: [...string]

		// The name of the IP configuration.
		name!: string

		// Whether this ip_configuration is the primary one.
		primary!: bool

		// The identifier of the subnet.
		subnet_id!: string
	})

	_#defs: "/$defs/network_profile/$defs/ip_configuration/$defs/public_ip_address_configuration": close({
		// The domain name label for the DNS settings.
		domain_name_label!: string

		// The idle timeout in minutes.
		idle_timeout!: number

		// The name of the public IP address configuration.
		name!: string
	})

	_#defs: "/$defs/os_profile_linux_config/$defs/ssh_keys": close({
		key_data?: string

		// The path of the destination file on the Virtual Machine.
		path!: string
	})

	_#defs: "/$defs/os_profile_secrets/$defs/vault_certificates": close({
		// (Required, on windows machines) Specifies the certificate store on the
		// Virtual Machine where the certificate should be added to.
		certificate_store?: string

		// It is the Base64 encoding of a JSON Object which is encoded in UTF-8 of which
		// the contents need to be `data`, `dataType` and `password`.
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
		// The URL of the certificate with which new Virtual Machines are provisioned.
		certificate_url?: string

		// The protocol of the listener.
		protocol!: string
	})
}
