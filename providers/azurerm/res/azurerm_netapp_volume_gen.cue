package res

import "list"

azurerm_netapp_volume: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_volume")
	close({
		cool_access?: matchN(1, [#cool_access, list.MaxItems(1) & [...#cool_access]])
		data_protection_advanced_ransomware?: matchN(1, [
			#data_protection_advanced_ransomware,
			list.MaxItems(1) & [...#data_protection_advanced_ransomware],
		])
		data_protection_backup_policy?: matchN(1, [
			#data_protection_backup_policy,
			list.MaxItems(1) & [...#data_protection_backup_policy],
		])
		data_protection_replication?: matchN(1, [
			#data_protection_replication,
			list.MaxItems(1) & [...#data_protection_replication],
		])
		data_protection_snapshot_policy?: matchN(1, [
			#data_protection_snapshot_policy,
			list.MaxItems(1) & [...#data_protection_snapshot_policy],
		])
		export_policy_rule?: matchN(1, [#export_policy_rule, list.MaxItems(5) & [...#export_policy_rule]])
		timeouts?:           #timeouts

		// While auto splitting the short term clone volume, if the parent pool does not
		// have enough space to accommodate the volume after split, it will be
		// automatically resized, which will lead to increased billing. To accept
		// capacity pool size auto grow and create a short term clone volume, set the
		// property as accepted. Can only be used in conjunction with
		// `create_from_snapshot_resource_id`.
		accept_grow_capacity_pool_for_short_term_clone_split?: string

		// The name of the NetApp account in which the NetApp Pool should be created.
		account_name!: string

		// Whether the NetApp Volume is enabled for Azure VMware Solution (AVS) datastore purpose.
		azure_vmware_data_store_enabled?: bool

		// Whether the large volume runs in Breakthrough Mode, placing it on dedicated
		// capacity that delivers higher throughput and larger capacity.
		breakthrough_mode_enabled?: bool

		// Creates volume from snapshot. Following properties must be the same as the
		// original volume where the snapshot was taken from: `protocols`, `subnet_id`,
		// `location`, `service_level`, `resource_group_name` and `account_name`.
		create_from_snapshot_resource_id?: string

		// The encryption key source, it can be `Microsoft.NetApp` for platform managed
		// keys or `Microsoft.KeyVault` for customer-managed keys.
		encryption_key_source?: string
		id?:                    string

		// Enable to allow Kerberos secured volumes. Requires appropriate export rules
		// as well as the parent `azurerm_netapp_account` having a defined AD
		// connection.
		kerberos_enabled?: bool

		// The Private Endpoint ID for Key Vault, which is required when using customer-managed keys.
		key_vault_private_endpoint_id?: string

		// Whether the volume is a large volume.
		large_volume_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the NetApp Volume.
		name!: string
		mount_target?: [...close({
			ip_address?:      string
			smb_server_fqdn?: string
		})]

		// Which network feature to use. This is a feature in public preview and for
		// more information about it and how to register, refer to [Configure network
		// features for an Azure NetApp Files
		// volume](https://learn.microsoft.com/azure/azure-netapp-files/configure-network-features).
		network_features?: string

		// The name of the NetApp pool in which the NetApp Volume should be created.
		pool_name!: string

		// The target volume protocol expressed as a list. Protocol conversion between
		// `NFSv3` and `NFSv4.1` and vice-versa is supported without recreating the
		// volume, however export policy rules must be updated accordingly to avoid
		// configuration drift (e.g., when converting from `NFSv3` to `NFSv4.1`, set
		// `nfsv3_enabled = false` and `nfsv41_enabled = true` in export policy rules).
		// Dual protocol scenario is supported for CIFS and NFSv3, for more
		// information, refer to [Create a dual-protocol volume for Azure NetApp
		// Files](https://learn.microsoft.com/azure/azure-netapp-files/create-volumes-dual-protocol)
		// document.
		protocols?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Volume security style. In a dual-protocol volume, if not provided, its value will be `ntfs`.
		security_style?: string

		// The target performance of the file system.
		service_level!: string

		// SMB3 encryption option should be used only for SMB/DualProtocol volumes.
		// Using it for any other workloads is not supported.
		smb3_protocol_encryption_enabled?: bool

		// Enable access based enumeration setting for SMB/Dual Protocol volume. When
		// enabled, users who do not have permission to access a shared folder or file
		// underneath it, do not see that shared resource displayed in their
		// environment.
		smb_access_based_enumeration_enabled?: bool

		// Continuous availability option should be used only for SQL and FSLogix
		// workloads. Using it for any other SMB workloads is not supported.
		smb_continuous_availability_enabled?: bool

		// Enable non browsable share setting for SMB/Dual Protocol volume. When
		// enabled, it restricts windows clients to browse the share.
		smb_non_browsable_enabled?: bool

		// Whether the .snapshot (NFS clients) or ~snapshot (SMB clients) path of a volume is visible.
		snapshot_directory_visible?: bool

		// The maximum Storage Quota allowed for a file system in Gigabytes.
		storage_quota_in_gb!: number

		// The ID of the Subnet the NetApp Volume resides in, which must have the
		// `Microsoft.NetApp/volumes` delegation.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Throughput of this volume in Mibps.
		throughput_in_mibps?: number

		// The unix permissions for an NFS volume are accepted in a four-digit octal
		// format. The first digit selects the set user ID (4), set group ID (2), and
		// sticky bit (1) attributes. The second digit selects the permissions for the
		// owner of the file: read (4), write (2), and execute (1). The third digit
		// selects the permissions for users in the same group. The fourth digit
		// selects the permissions for users not in the group.
		unix_permissions?: string

		// A unique file path for the volume. Used when creating mount targets.
		volume_path!: string

		// The availability zone to deploy to.
		zone?: string
	})

	#cool_access: close({
		// The coolness period in days for the volume. Possible vales are between `2` and `183`.
		coolness_period_in_days!: number

		// The cool access retrieval policy for the volume.
		retrieval_policy!: string

		// The cool access tiering policy for the volume.
		tiering_policy!: string
	})

	#data_protection_advanced_ransomware: close({
		// Enable or disable the Advanced Ransomware Protection feature.
		protection_enabled!: bool
	})

	#data_protection_backup_policy: close({
		// The ID of the backup policy to associate with this volume.
		backup_policy_id!: string

		// The ID of the Backup Vault to associate with this volume.
		backup_vault_id!: string

		// If set to false, the backup policy will not be enabled on this volume, thus
		// disabling scheduled backups.
		policy_enabled?: bool
	})

	#data_protection_replication: close({
		// The endpoint type, default value is `dst` for destination.
		endpoint_type?: string

		// The Azure Region in which to provision the resource.
		remote_volume_location!: string

		// Resource ID of the primary volume.
		remote_volume_resource_id!: string

		// Replication frequency.
		replication_frequency!: string
	})

	#data_protection_snapshot_policy: close({
		// Resource ID of the snapshot policy to apply to the volume.
		snapshot_policy_id!: string
	})

	#export_policy_rule: close({
		// A list of allowed clients IPv4 addresses.
		allowed_clients!: [...string]

		// Whether Kerberos 5 read-only access is permitted to this volume.
		kerberos_5_read_only_enabled?: bool

		// Whether Kerberos 5 read/write is permitted to this volume.
		kerberos_5_read_write_enabled?: bool

		// Whether Kerberos 5i read-only is permitted to this volume.
		kerberos_5i_read_only_enabled?: bool

		// Whether Kerberos 5i read/write is permitted to this volume.
		kerberos_5i_read_write_enabled?: bool

		// Whether Kerberos 5p read-only is permitted to this volume.
		kerberos_5p_read_only_enabled?: bool

		// Whether Kerberos 5p read/write is permitted to this volume.
		kerberos_5p_read_write_enabled?: bool

		// A list of allowed protocols. Only a single element is supported at this time.
		protocol?: [...string]

		// Whether root access is permitted to this volume.
		root_access_enabled?: bool

		// The index number of the rule.
		rule_index!: number

		// Whether the unix filesystem is read-only.
		unix_read_only?: bool

		// Whether the unix filesystem is read-write.
		unix_read_write?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
