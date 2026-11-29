package res

import "list"

aws_glue_trigger: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_glue_trigger")
	close({
		actions!:                  matchN(1, [#actions, list.MinItems(1) & [...#actions]])
		event_batching_condition?: matchN(1, [#event_batching_condition, [...#event_batching_condition]])
		predicate?:                matchN(1, [#predicate, list.MaxItems(1) & [...#predicate]])
		timeouts?:                 #timeouts
		arn?:                      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:            string
		description?:       string
		enabled?:           bool
		id?:                string
		name!:              string
		schedule?:          string
		start_on_creation?: bool
		state?:             string
		tags?: [string]:     string
		tags_all?: [string]: string
		type!:          string
		workflow_name?: string
	})

	#actions: close({
		notification_property?: matchN(1, [
			_#defs."/$defs/actions/$defs/notification_property",
			list.MaxItems(1) & [..._#defs."/$defs/actions/$defs/notification_property"],
		])
		arguments?: [string]: string
		crawler_name?:           string
		job_name?:               string
		security_configuration?: string
		timeout?:                number
	})

	#event_batching_condition: close({
		batch_size!:   number
		batch_window?: number
	})

	#predicate: close({
		conditions!: matchN(1, [
			_#defs."/$defs/predicate/$defs/conditions",
			list.MinItems(1) & [..._#defs."/$defs/predicate/$defs/conditions"],
		])
		logical?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})

	_#defs: "/$defs/actions/$defs/notification_property": close({notify_delay_after?: number})

	_#defs: "/$defs/predicate/$defs/conditions": close({
		crawl_state?:      string
		crawler_name?:     string
		job_name?:         string
		logical_operator?: string
		state?:            string
	})
}
