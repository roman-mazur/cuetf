package data

azurerm_elastic_san_volume_snapshot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_elastic_san_volume_snapshot")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Elastic SAN Volume Snapshot.
		name!: string

		// The resource ID from which the Snapshot is created.
		source_id?: string

		// The size of source volume.
		source_volume_size_in_gib?: number

		// The Elastic SAN Volume Group ID within which the Elastic SAN Volume Snapshot exists.
		volume_group_id!: string

		// The source volume name of the Snapshot.
		volume_name?: string
	})

	#timeouts: close({read?: string})
}
