package res

azurerm_netapp_volume_quota_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_volume_quota_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Volume Quota Rule.
		name!: string

		// Quota size in kibibytes.
		quota_size_in_kib!: number

		// Quota Target. This can be Unix UID/GID for NFSv3/NFSv4.1 volumes and Windows
		// User SID for CIFS based volumes.
		quota_target?: string

		// Quota type. `IndividualGroupQuota` and `DefaultGroupQuota` are not applicable
		// to SMB and dual-protocol volumes.
		quota_type!: string

		// The NetApp volume ID where the Volume Quota Rule is assigned to.
		volume_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
