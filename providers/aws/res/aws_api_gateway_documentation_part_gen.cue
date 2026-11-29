package res

import "list"

aws_api_gateway_documentation_part: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_api_gateway_documentation_part")
	close({
		location!:              matchN(1, [#location, list.MaxItems(1) & list.MinItems(1) & [...#location]])
		documentation_part_id?: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:      string
		id?:          string
		properties!:  string
		rest_api_id!: string
	})

	#location: close({
		method?:      string
		name?:        string
		path?:        string
		status_code?: string
		type!:        string
	})
}
