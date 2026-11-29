package res

import "list"

aws_resourcegroups_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_resourcegroups_group")
	close({
		configuration?:  matchN(1, [#configuration, [...#configuration]])
		resource_query?: matchN(1, [#resource_query, list.MaxItems(1) & [...#resource_query]])
		timeouts?:       #timeouts
		arn?:            string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:      string
		description?: string
		id?:          string
		name!:        string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#configuration: close({
		parameters?: matchN(1, [
			_#defs."/$defs/configuration/$defs/parameters",
			[..._#defs."/$defs/configuration/$defs/parameters"],
		])
		type!: string
	})

	#resource_query: close({
		query!: string
		type?:  string
	})

	#timeouts: close({
		create?: string
		update?: string
	})

	_#defs: "/$defs/configuration/$defs/parameters": close({
		name!:   string
		values!: [...string]
	})
}
