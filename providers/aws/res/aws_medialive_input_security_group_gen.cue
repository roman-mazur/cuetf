package res

import "list"

aws_medialive_input_security_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_medialive_input_security_group")
	close({
		timeouts?:        #timeouts
		whitelist_rules!: matchN(1, [#whitelist_rules, list.MinItems(1) & [...#whitelist_rules]])
		arn?:             string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string
		id?:     string
		inputs?: [...string]
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})

	#whitelist_rules: close({cidr!: string})
}
