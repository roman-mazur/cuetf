package res

import "list"

aws_appintegrations_event_integration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_appintegrations_event_integration")
	close({
		event_filter!: matchN(1, [#event_filter, list.MaxItems(1) & list.MinItems(1) & [...#event_filter]])
		arn?:          string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		description?:     string
		eventbridge_bus!: string
		id?:              string
		name!:            string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#event_filter: close({source!: string})
}
