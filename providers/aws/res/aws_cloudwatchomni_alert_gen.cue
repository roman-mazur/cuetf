package res

aws_cloudwatchomni_alert: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_cloudwatchomni_alert")
	close({
		notification_rule?: matchN(1, [#notification_rule, [...#notification_rule]])
		rule?:              matchN(1, [#rule, [...#rule]])
		alert_id?:          string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                string
		arn?:                   string
		description?:           string
		name!:                  string
		notifications_enabled?: bool
		profile_id!:            string
		space_id!:              string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#notification_rule: close({
		target?: matchN(1, [
			_#defs."/$defs/notification_rule/$defs/target",
			[..._#defs."/$defs/notification_rule/$defs/target"],
		])
		trigger?: matchN(1, [
			_#defs."/$defs/notification_rule/$defs/trigger",
			[..._#defs."/$defs/notification_rule/$defs/trigger"],
		])
	})

	#rule: close({
		telemetry_rule?: matchN(1, [
			_#defs."/$defs/rule/$defs/telemetry_rule",
			[..._#defs."/$defs/rule/$defs/telemetry_rule"],
		])
	})

	_#defs: "/$defs/notification_rule/$defs/target": close({
		arn!: string
		metadata?: [string]: string
		type!: string
	})

	_#defs: "/$defs/notification_rule/$defs/trigger": close({state_values?: [...string]})

	_#defs: "/$defs/rule/$defs/telemetry_rule": close({
		condition?: matchN(1, [
			_#defs."/$defs/rule/$defs/telemetry_rule/$defs/condition",
			[..._#defs."/$defs/rule/$defs/telemetry_rule/$defs/condition"],
		])
		evaluation?: matchN(1, [
			_#defs."/$defs/rule/$defs/telemetry_rule/$defs/evaluation",
			[..._#defs."/$defs/rule/$defs/telemetry_rule/$defs/evaluation"],
		])
		no_data?: matchN(1, [
			_#defs."/$defs/rule/$defs/telemetry_rule/$defs/no_data",
			[..._#defs."/$defs/rule/$defs/telemetry_rule/$defs/no_data"],
		])
		query?: matchN(1, [
			_#defs."/$defs/rule/$defs/telemetry_rule/$defs/query",
			[..._#defs."/$defs/rule/$defs/telemetry_rule/$defs/query"],
		])
	})

	_#defs: "/$defs/rule/$defs/telemetry_rule/$defs/condition": close({
		comparator!:         string
		critical_threshold?: number
		threshold_field?:    string
		threshold_mode!:     string
		warning_threshold?:  number
	})

	_#defs: "/$defs/rule/$defs/telemetry_rule/$defs/evaluation": close({
		interval_seconds!:          number
		pending_duration_seconds?:  number
		recovery_duration_seconds?: number
	})

	_#defs: "/$defs/rule/$defs/telemetry_rule/$defs/no_data": close({treat_as!: string})

	_#defs: "/$defs/rule/$defs/telemetry_rule/$defs/query": close({
		expression!: string
		language!:   string
	})
}
