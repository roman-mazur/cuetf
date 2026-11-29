package res

import "list"

aws_cognito_identity_pool_roles_attachment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_cognito_identity_pool_roles_attachment")
	close({
		role_mapping?: matchN(1, [#role_mapping, [...#role_mapping]])
		id?:           string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:           string
		identity_pool_id!: string
		roles!: [string]: string
	})

	#role_mapping: close({
		mapping_rule?: matchN(1, [
			_#defs."/$defs/role_mapping/$defs/mapping_rule",
			list.MaxItems(25) & [..._#defs."/$defs/role_mapping/$defs/mapping_rule"],
		])
		ambiguous_role_resolution?: string
		identity_provider!:         string
		type!:                      string
	})

	_#defs: "/$defs/role_mapping/$defs/mapping_rule": close({
		claim!:      string
		match_type!: string
		role_arn!:   string
		value!:      string
	})
}
