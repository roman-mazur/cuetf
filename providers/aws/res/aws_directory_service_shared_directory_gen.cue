package res

import "list"

aws_directory_service_shared_directory: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_directory_service_shared_directory")
	close({
		target!:       matchN(1, [#target, list.MaxItems(1) & list.MinItems(1) & [...#target]])
		timeouts?:     #timeouts
		directory_id!: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:              string
		id?:                  string
		method?:              string
		notes?:               string
		shared_directory_id?: string
	})

	#target: close({
		id!:   string
		type?: string
	})

	#timeouts: close({delete?: string})
}
