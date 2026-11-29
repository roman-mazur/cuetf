package res

import "list"

aws_ssoadmin_instance_access_control_attributes: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_ssoadmin_instance_access_control_attributes")
	close({
		attribute!: matchN(1, [#attribute, list.MinItems(1) & [...#attribute]])
		id?:        string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:        string
		instance_arn!:  string
		status?:        string
		status_reason?: string
	})

	#attribute: close({
		value!: matchN(1, [
			_#defs."/$defs/attribute/$defs/value",
			list.MinItems(1) & [..._#defs."/$defs/attribute/$defs/value"],
		])
		key!: string
	})

	_#defs: "/$defs/attribute/$defs/value": close({source!: [...string]})
}
