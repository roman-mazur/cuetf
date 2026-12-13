package res

azurerm_site_recovery_vmware_replicated_vm: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_vmware_replicated_vm")
	close({
		managed_disk?:      matchN(1, [#managed_disk, [...#managed_disk]])
		network_interface?: matchN(1, [#network_interface, [...#network_interface]])
		timeouts?:          #timeouts

		// The name of VMWare appliance which handles the replication.
		appliance_name!: string

		// The ID of the Storage Account that should be used for logging during replication.
		default_log_storage_account_id?: string

		// The type of Storage Account that should be used for recovery disks when a failover is done.
		default_recovery_disk_type?: string

		// The ID of the default Disk Encryption Set that should be used for the disks
		// when a failover is done.
		default_target_disk_encryption_set_id?: string
		id?:                                    string

		// The license type of the VM.
		license_type?: string

		// Name of group in which all machines will replicate together and have shared
		// crash consistent and app-consistent recovery points when failed over.
		multi_vm_group_name?: string

		// The name of the replicated VM.
		name!: string

		// The name of the credential to access the source VM. More information about
		// the credentials could be found
		// [here](https://learn.microsoft.com/azure/site-recovery/deploy-vmware-azure-replication-appliance-modernized).
		physical_server_credential_name!: string

		// The ID of the Replication Policy.
		recovery_replication_policy_id!: string

		// The ID of the Recovery Services Vault.
		recovery_vault_id!: string

		// The name of the source VM in VMWare.
		source_vm_name!: string

		// The ID of Availability Set that the new VM should belong to when a failover is done.
		target_availability_set_id?: string

		// The ID of the Storage Account.
		target_boot_diagnostics_storage_account_id?: string

		// The ID of network to use when a failover is done.
		target_network_id?: string

		// The ID of the Proximity Placement Group.
		target_proximity_placement_group_id?: string

		// The ID of the Resource Group.
		target_resource_group_id!: string

		// Name of the VM that should be created when a failover is done.
		target_vm_name!: string

		// Size of the VM that should be created when a failover is done, such as
		// `Standard_F2`. If it's not specified, it will automatically be set by
		// detecting the source VM size.
		target_vm_size?: string

		// The Availability Zone where the Failover VM should exist.
		target_zone?: string

		// The ID of the Virtual Network.
		test_network_id?: string
	})

	#managed_disk: close({
		// The ID of the disk to be replicated.
		disk_id!: string

		// The ID of the Storage Account.
		log_storage_account_id?: string

		// The ID of the Disk Encryption Set.
		target_disk_encryption_set_id?: string

		// The disk type of the disk to be created when a failover is done.
		target_disk_type!: string
	})

	#network_interface: close({
		// Whether this `network_interface` is primary for the replicated VM.
		is_primary!: bool

		// Mac address of the network interface of source VM.
		source_mac_address!: string

		// Static IP to assign when a failover is done.
		target_static_ip?: string

		// Name of the subnet to use when a failover is done.
		target_subnet_name?: string

		// Name of the subnet to use when a test failover is done.
		test_subnet_name?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
