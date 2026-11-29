package data

aws_identitystore_group_memberships: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_identitystore_group_memberships")
	close({
		group_id!: string
		group_memberships?: [...close({
			group_id?:          string
			identity_store_id?: string
			member_id?:         close({user_id?: string})
			membership_id?:     string
		})]
		identity_store_id!: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string
	})
}
