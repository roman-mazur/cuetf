package res

aws_devopsagent_asset_file: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_devopsagent_asset_file")
	close({
		content?: matchN(1, [#content, [...#content]])

		// Identifier of the Agent Space containing the asset. Changing this value requires replacement.
		agent_space_id!: string

		// Identifier of the asset containing the file. Changing this value requires replacement.
		asset_id!: string

		// Creation timestamp in RFC 3339 format.
		created_at?: string

		// JSON document describing the file. Updates replace supplied top-level fields
		// and retain omitted fields in AWS; removing a field from this document does
		// not delete it from AWS.
		metadata?: string

		// Full JSON metadata returned by AWS, including retained fields and service-provided defaults.
		metadata_actual?: string

		// Path of the file within the asset. Changing this value requires replacement.
		path!: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string

		// Last update timestamp in RFC 3339 format.
		updated_at?: string

		// Asset version the file belongs to.
		version?: number
	})

	#content: close({
		// Base64-encoded binary file content.
		bytes?: string

		// Text file content.
		text?: string
	})
}
