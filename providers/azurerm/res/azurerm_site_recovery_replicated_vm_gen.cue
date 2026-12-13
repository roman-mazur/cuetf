package res

azurerm_site_recovery_replicated_vm: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_replicated_vm")
	close({
		timeouts?: #timeouts
		id?:       string

		// Name of group in which all machines will replicate together and have shared
		// crash consistent and app-consistent recovery points when failed over.
		multi_vm_group_name?: string
		managed_disk?: [...close({
			disk_id?:                    string
			staging_storage_account_id?: string
			target_disk_encryption?: [...close({
				disk_encryption_key?: [...close({
					secret_url?: string
					vault_id?:   string
				})]
				key_encryption_key?: [...close({
					key_url?:  string
					vault_id?: string
				})]
			})]
			target_disk_encryption_set_id?: string
			target_disk_type?:              string
			target_replica_disk_type?:      string
			target_resource_group_id?:      string
		})]

		// The name of the replication for the replicated VM.
		name!: string

		// ID of the policy to use for this replicated VM.
		recovery_replication_policy_id!: string

		// The name of the vault that should be updated.
		recovery_vault_name!: string
		network_interface?: [...close({
			ip_configuration?: [...close({
				failover_test_public_ip_address_id?:              string
				failover_test_static_ip?:                         string
				failover_test_subnet_name?:                       string
				name?:                                            string
				primary?:                                         bool
				recovery_load_balancer_backend_address_pool_ids?: [...string]
				recovery_public_ip_address_id?:                   string
				target_static_ip?:                                string
				target_subnet_name?:                              string
			})]
			source_network_interface_id?: string
		})]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Name of fabric that should contain this replication.
		source_recovery_fabric_name!: string

		// Name of the protection container to use.
		source_recovery_protection_container_name!: string

		// ID of the VM to replicate.
		source_vm_id!: string

		// ID of Availability Set that the new VM should belong to when a failover is done.
		target_availability_set_id?: string

		// ID of the Storage Account which the new VM should used for boot diagnostic
		// when a failover is done.
		target_boot_diagnostic_storage_account_id?: string

		// ID of the Capacity Reservation Group where the new VM should belong to when a failover is done.
		target_capacity_reservation_group_id?: string

		// The Edge Zone within the Azure Region to deploy to.
		target_edge_zone?: string

		// Network to use when a failover is done (recommended to set if any
		// network_interface is configured for failover).
		target_network_id?: string

		// ID of Proximity Placement Group the new VM should belong to when a failover is done.
		target_proximity_placement_group_id?: string

		// ID of fabric where the VM replication should be handled when a failover is done.
		target_recovery_fabric_id!: string

		// ID of protection container where the VM replication should be created when a failover is done.
		target_recovery_protection_container_id!: string

		// ID of Resource Group where the VM should be created when a failover is done.
		target_resource_group_id!: string

		// ID of the Virtual Machine Scale Set which the new VM should belong to when a failover is done.
		target_virtual_machine_scale_set_id?: string

		// The size the Virtual Machine should have.
		target_virtual_machine_size?: string

		// The availability zone to deploy to.
		target_zone?: string

		// Network to use when a test failover is done.
		test_network_id?: string
		unmanaged_disk?: [...close({
			disk_uri?:                   string
			staging_storage_account_id?: string
			target_storage_account_id?:  string
		})]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
