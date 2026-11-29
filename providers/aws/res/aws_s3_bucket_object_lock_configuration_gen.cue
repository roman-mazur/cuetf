package res

import "list"

aws_s3_bucket_object_lock_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_s3_bucket_object_lock_configuration")
	close({
		rule?:   matchN(1, [#rule, list.MaxItems(1) & [...#rule]])
		bucket!: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:              string
		id?:                  string
		object_lock_enabled?: string
		token?:               string
	})

	#rule: close({
		default_retention!: matchN(1, [
			_#defs."/$defs/rule/$defs/default_retention",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/rule/$defs/default_retention"],
		])
	})

	_#defs: "/$defs/rule/$defs/default_retention": close({
		default_event_hold?: matchN(1, [
			_#defs."/$defs/rule/$defs/default_retention/$defs/default_event_hold",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/default_retention/$defs/default_event_hold"],
		])
		days?:  number
		mode?:  string
		years?: number
	})

	_#defs: "/$defs/rule/$defs/default_retention/$defs/default_event_hold": close({
		days?:  number
		years?: number
	})
}
