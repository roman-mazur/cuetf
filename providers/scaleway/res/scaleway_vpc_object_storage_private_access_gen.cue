package res

scaleway_vpc_object_storage_private_access: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/scaleway_vpc_object_storage_private_access")
	close({
		// The ID of the Object Storage private access, in the `{region}/{vpc_id}` format.
		id?: string

		// IDs of the Private Networks that can reach Object Storage over the private network.
		private_network_ids!: [...string]

		// The region of the VPC. Defaults to the region configured on the provider.
		region?: string

		// The Scaleway Resource Name (SRN) of the VPC
		srn?: string

		// The ID of the VPC for which Object Storage private access is enabled.
		vpc_id!: string
	})
}
