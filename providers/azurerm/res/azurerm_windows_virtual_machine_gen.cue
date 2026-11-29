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
		timeouts?:                                               #timeouts
		winrm_listener?:                                         matchN(1, [#winrm_listener, [...#winrm_listener]])
		admin_password?:                                         string
		admin_username?:                                         string
		allow_extension_operations?:                             bool
		automatic_updates_enabled?:                              bool
		availability_set_id?:                                    string
		bypass_platform_safety_checks_on_user_schedule_enabled?: bool
		capacity_reservation_group_id?:                          string
		computer_name?:                                          string
		custom_data?:                                            string
		dedicated_host_group_id?:                                string
		dedicated_host_id?:                                      string
		disk_controller_type?:                                   string
		edge_zone?:                                              string
		encryption_at_host_enabled?:                             bool
		eviction_policy?:                                        string
		extensions_time_budget?:                                 string
		hotpatching_enabled?:                                    bool
		id?:                                                     string
		license_type?:                                           string
		location!:                                               string
		max_bid_price?:                                          number
		name!:                                                   string
		network_interface_ids!:                                  [...string]
		os_managed_disk_id?:                                     string
		patch_assessment_mode?:                                  string
		patch_mode?:                                             string
		platform_fault_domain?:                                  number
		priority?:                                               string
		private_ip_address?:                                     string
		private_ip_addresses?:                                   [...string]
		provision_vm_agent?:                                     bool
		proximity_placement_group_id?:                           string
		public_ip_address?:                                      string
		public_ip_addresses?:                                    [...string]
		reboot_setting?:                                         string
		resource_group_name!:                                    string
		secure_boot_enabled?:                                    bool
		size!:                                                   string
		source_image_id?:                                        string
		tags?: [string]: string
		timezone?:                          string
		user_data?:                         string
		virtual_machine_id?:                string
		virtual_machine_scale_set_id?:      string
		vm_agent_platform_updates_enabled?: bool
		vtpm_enabled?:                      bool
		zone?:                              string
	})

	#additional_capabilities: close({
		hibernation_enabled?: bool
		ultra_ssd_enabled?:   bool
	})

	#additional_unattend_content: close({
		content!: string
		setting!: string
	})

	#boot_diagnostics: close({storage_account_uri?: string})

	#gallery_application: close({
		automatic_upgrade_enabled?:                   bool
		configuration_blob_uri?:                      string
		order?:                                       number
		tag?:                                         string
		treat_failure_as_deployment_failure_enabled?: bool
		version_id!:                                  string
	})

	#identity: close({
		identity_ids?: [...string]
		principal_id?: string
		tenant_id?:    string
		type!:         string
	})

	#os_disk: close({
		diff_disk_settings?: matchN(1, [
			_#defs."/$defs/os_disk/$defs/diff_disk_settings",
			list.MaxItems(1) & [..._#defs."/$defs/os_disk/$defs/diff_disk_settings"],
		])
		caching!:                          string
		disk_encryption_set_id?:           string
		disk_size_gb?:                     number
		id?:                               string
		name?:                             string
		secure_vm_disk_encryption_set_id?: string
		security_encryption_type?:         string
		storage_account_type?:             string
		write_accelerator_enabled?:        bool
	})

	#os_image_notification: close({timeout?: string})

	#plan: close({
		name!:      string
		product!:   string
		publisher!: string
	})

	#secret: close({
		certificate!: matchN(1, [
			_#defs."/$defs/secret/$defs/certificate",
			list.MinItems(1) & [..._#defs."/$defs/secret/$defs/certificate"],
		])
		key_vault_id!: string
	})

	#source_image_reference: close({
		offer!:     string
		publisher!: string
		sku!:       string
		version!:   string
	})

	#termination_notification: close({
		enabled!: bool
		timeout?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#winrm_listener: close({
		certificate_url?: string
		protocol!:        string
	})

	_#defs: "/$defs/os_disk/$defs/diff_disk_settings": close({
		option!:    string
		placement?: string
	})

	_#defs: "/$defs/secret/$defs/certificate": close({
		store!: string
		url!:   string
	})
}
