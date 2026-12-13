package data

azurerm_netapp_volume_quota_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_netapp_volume_quota_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Volume Quota Rule.
		name!: string

		// The quota size in kibibytes.
		quota_size_in_kib?: number

		// The quota Target.
		quota_target?: string

		// The quota type.
		quota_type?: string

		// The NetApp volume ID where the Volume Quota Rule is assigned to.
		volume_id!: string
	})

	#timeouts: close({read?: string})
}
