package res

import "list"

aws_vpclattice_target_group_attachment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_vpclattice_target_group_attachment")
	close({
		target!:   matchN(1, [#target, list.MaxItems(1) & list.MinItems(1) & [...#target]])
		timeouts?: #timeouts
		id?:       string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                  string
		target_group_identifier!: string
	})

	#target: close({
		id!:   string
		port?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
	})
}
