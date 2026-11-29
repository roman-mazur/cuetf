package res

import "list"

aws_ssoadmin_permissions_boundary_attachment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_ssoadmin_permissions_boundary_attachment")
	close({
		permissions_boundary!: matchN(1, [
			#permissions_boundary,
			list.MaxItems(1) & list.MinItems(1) & [...#permissions_boundary],
		])
		timeouts?: #timeouts
		id?:       string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:             string
		instance_arn!:       string
		permission_set_arn!: string
	})

	#permissions_boundary: close({
		customer_managed_policy_reference?: matchN(1, [
			_#defs."/$defs/permissions_boundary/$defs/customer_managed_policy_reference",
			list.MaxItems(1) & [..._#defs."/$defs/permissions_boundary/$defs/customer_managed_policy_reference"],
		])
		managed_policy_arn?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
	})

	_#defs: "/$defs/permissions_boundary/$defs/customer_managed_policy_reference": close({
		name!: string
		path?: string
	})
}
