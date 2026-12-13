package data

azurerm_netapp_volume: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_netapp_volume")
	close({
		timeouts?: #timeouts

		// The accept grow capacity pool for short term clone split property.
		accept_grow_capacity_pool_for_short_term_clone_split?: string

		// The name of the NetApp account where the NetApp pool exists.
		account_name!: string

		// Whether the large volume runs in Breakthrough Mode, placing it on dedicated
		// capacity that provides higher throughput and greater capacity.
		breakthrough_mode_enabled?: bool

		// An Advanced Ransomware Protection (ARP) data protection block.
		data_protection_advanced_ransomware?: [...close({protection_enabled?: bool})]

		// A data protection backup policy block.
		data_protection_backup_policy?: [...close({
			backup_policy_id?: string
			backup_vault_id?:  string
			policy_enabled?:   bool
		})]

		// Volume data protection replication block.
		data_protection_replication?: [...close({
			endpoint_type?:             string
			remote_volume_location?:    string
			remote_volume_resource_id?: string
			replication_frequency?:     string
		})]
		encryption_key_source?: string

		// Whether the volume is a large volume.
		large_volume_enabled?: bool
		id?:                   string

		// The Azure Region in which the resource exists.
		location?:                      string
		key_vault_private_endpoint_id?: string

		// The name of the NetApp Volume.
		name!: string

		// Network features in use `Basic` or `Standard`.
		network_features?: string

		// The name of the NetApp pool where the NetApp volume exists.
		pool_name!: string
		mount_target?: [...close({
			ip_address?:      string
			smb_server_fqdn?: string
		})]

		// A list of protocol types enabled on volume.
		protocols?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Volume security style.
		security_style?: string

		// The service level of the file system.
		service_level?: string

		// Limits enumeration of files and folders (that is, listing the contents) in
		// SMB only to users with allowed access on the share.
		smb_access_based_enumeration_enabled?: bool

		// Limits clients from browsing for an SMB share.
		smb_non_browsable_enabled?: bool

		// The maximum Storage Quota in Gigabytes allowed for a file system.
		storage_quota_in_gb?: number

		// The ID of a Subnet in which the NetApp Volume resides.
		subnet_id?: string

		// The unique file path of the volume.
		volume_path?: string

		// The availability zone the resource is deployed to.
		zone?: string
	})

	#timeouts: close({read?: string})
}
