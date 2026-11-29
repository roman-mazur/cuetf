package res

import "list"

aws_connect_hours_of_operation: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_connect_hours_of_operation")
	close({
		config!: matchN(1, [#config, list.MinItems(1) & [...#config]])
		arn?:    string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                string
		description?:           string
		hours_of_operation_id?: string
		id?:                    string
		instance_id!:           string
		name!:                  string
		tags?: [string]:     string
		tags_all?: [string]: string
		time_zone!: string
	})

	#config: close({
		end_time!: matchN(1, [
			_#defs."/$defs/config/$defs/end_time",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/config/$defs/end_time"],
		])
		start_time!: matchN(1, [
			_#defs."/$defs/config/$defs/start_time",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/config/$defs/start_time"],
		])
		day!: string
	})

	_#defs: "/$defs/config/$defs/end_time": close({
		hours!:   number
		minutes!: number
	})

	_#defs: "/$defs/config/$defs/start_time": close({
		hours!:   number
		minutes!: number
	})
}
