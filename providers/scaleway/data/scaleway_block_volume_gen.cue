package data

scaleway_block_volume: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/scaleway_block_volume")
	close({
		// The ID of the volume, in the `{zone}/{uuid}` format.
		id?: string

		// The instance volume to create the block volume from
		instance_volume_id?: string

		// The maximum IO/s expected, must match available options
		iops?: number

		// UUID of the KMS key used to protect the volume's encryption
		kms_key_id?: string

		// The volume name
		name?: string

		// The project ID the volume belongs to. Defaults to the provider's project ID.
		project_id?: string

		// The volume size in GB
		size_in_gb?: number

		// The snapshot to create the volume from
		snapshot_id?: string

		// The Scaleway Resource Name (SRN) of the volume
		srn?: string

		// The tags associated with the volume
		tags?: [...string]

		// The ID of the volume
		volume_id?: string

		// The zone you want to attach the resource to
		zone?: string
	})
}
