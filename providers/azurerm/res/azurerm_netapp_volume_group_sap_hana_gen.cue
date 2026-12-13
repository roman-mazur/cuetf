package res

import "list"

azurerm_netapp_volume_group_sap_hana: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_volume_group_sap_hana")
	close({
		timeouts?: #timeouts
		volume!:   matchN(1, [#volume, list.MaxItems(5) & list.MinItems(2) & [...#volume]])

		// Name of the account where the application volume group belongs to.
		account_name!: string

		// The SAP System ID, maximum 3 characters, e.g. `SH9`.
		application_identifier!: string

		// Volume group description.
		group_description!: string
		id?:                string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Application Volume Group.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#volume: close({
		data_protection_replication?: matchN(1, [
			_#defs."/$defs/volume/$defs/data_protection_replication",
			list.MaxItems(1) & [..._#defs."/$defs/volume/$defs/data_protection_replication"],
		])
		data_protection_snapshot_policy?: matchN(1, [
			_#defs."/$defs/volume/$defs/data_protection_snapshot_policy",
			list.MaxItems(1) & [..._#defs."/$defs/volume/$defs/data_protection_snapshot_policy"],
		])
		export_policy_rule!: matchN(1, [
			_#defs."/$defs/volume/$defs/export_policy_rule",
			list.MaxItems(5) & list.MinItems(1) & [..._#defs."/$defs/volume/$defs/export_policy_rule"],
		])

		// The ID of the Capacity Pool.
		capacity_pool_id!: string

		// The encryption key source, it can be `Microsoft.NetApp` for platform managed
		// keys or `Microsoft.KeyVault` for customer-managed keys.
		encryption_key_source?: string
		id?:                    string

		// The Private Endpoint ID for Key Vault, which is required when using customer-managed keys.
		key_vault_private_endpoint_id?: string

		// The name which should be used for this volume.
		name!:               string
		mount_ip_addresses?: [...string]

		// Network features of the volume.
		network_features?: string

		// The target volume protocol expressed as a list. Protocol conversion between
		// `NFSv3` and `NFSv4.1` and vice-versa is supported without recreating the
		// volume group, however export policy rules must be updated accordingly to
		// avoid configuration drift (e.g., when converting from `NFSv3` to `NFSv4.1`,
		// set `nfsv3_enabled = false` and `nfsv41_enabled = true` in export policy
		// rules). Check [Configure application volume groups for the SAP HANA REST
		// API](https://learn.microsoft.com/azure/azure-netapp-files/configure-application-volume-group-sap-hana-api)
		// document for details.
		protocols!: [...string]

		// The ID of the Proximity Placement Group. For SAP-HANA application, it is
		// required to have PPG enabled so Azure NetApp Files can pin the volumes next
		// to your compute resources, check [Requirements and considerations for
		// application volume group for SAP
		// HANA](https://learn.microsoft.com/azure/azure-netapp-files/application-volume-group-considerations)
		// for details and other requirements.
		proximity_placement_group_id?: string

		// Volume security style.
		security_style!: string

		// Volume security style.
		service_level!: string

		// Whether the .snapshot (NFS clients) path of a volume is visible.
		snapshot_directory_visible!: bool

		// The maximum Storage Quota allowed for a file system in Gigabytes.
		storage_quota_in_gb!: number

		// The ID of the Subnet the NetApp Volume resides in, which must have the
		// `Microsoft.NetApp/volumes` delegation.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Throughput of this volume in Mibps.
		throughput_in_mibps!: number

		// A unique file path for the volume.
		volume_path!: string

		// Volume specification name.
		volume_spec_name!: string

		// The availability zone to deploy to.
		zone?: string
	})

	_#defs: "/$defs/volume/$defs/data_protection_replication": close({
		endpoint_type?: string

		// The Azure Region in which to provision the resource.
		remote_volume_location!:    string
		remote_volume_resource_id!: string
		replication_frequency!:     string
	})

	_#defs: "/$defs/volume/$defs/data_protection_snapshot_policy": close({
		// Resource ID of the snapshot policy to apply to the volume.
		snapshot_policy_id!: string
	})

	_#defs: "/$defs/volume/$defs/export_policy_rule": close({
		// A comma-separated list of allowed client IPv4 addresses.
		allowed_clients!: string

		// Enables NFSv3. This cannot be enabled if volume has NFSv4.1 as its protocol.
		nfsv3_enabled!: bool

		// Enables NFSv4.1. This cannot be enabled if volume has NFSv3 as its protocol.
		nfsv41_enabled!: bool

		// Whether root access is permitted to this volume.
		root_access_enabled?: bool

		// The index number of the rule, must start at 1 and maximum 5.
		rule_index!: number

		// Whether the unix filesystem is read-only.
		unix_read_only?: bool

		// Whether the unix filesystem is read-write.
		unix_read_write?: bool
	})
}
