package res

import "list"

aws_cloudwatch_metric_alarm: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_cloudwatch_metric_alarm")
	close({
		evaluation_criteria?:   matchN(1, [#evaluation_criteria, list.MaxItems(1) & [...#evaluation_criteria]])
		evaluation_window?:     matchN(1, [#evaluation_window, list.MaxItems(1) & [...#evaluation_window]])
		metric_query?:          matchN(1, [#metric_query, [...#metric_query]])
		warm_up_configuration?: matchN(1, [#warm_up_configuration, list.MaxItems(1) & [...#warm_up_configuration]])
		actions_enabled?:       bool

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:              string
		alarm_actions?:       [...string]
		alarm_description?:   string
		alarm_name!:          string
		arn?:                 string
		comparison_operator?: string
		datapoints_to_alarm?: number
		dimensions?: [string]: string
		evaluate_low_sample_count_percentiles?: string
		evaluation_interval?:                   number
		evaluation_periods?:                    number
		extended_statistic?:                    string
		id?:                                    string
		insufficient_data_actions?:             [...string]
		metric_name?:                           string
		namespace?:                             string
		ok_actions?:                            [...string]
		period?:                                number
		statistic?:                             string
		tags?: [string]:     string
		tags_all?: [string]: string
		threshold?:           number
		threshold_metric_id?: string
		treat_missing_data?:  string
		unit?:                string
	})

	#evaluation_criteria: close({
		promql_criteria!: matchN(1, [
			_#defs."/$defs/evaluation_criteria/$defs/promql_criteria",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/evaluation_criteria/$defs/promql_criteria"],
		])
	})

	#evaluation_window: close({
		wall_clock_window!: matchN(1, [
			_#defs."/$defs/evaluation_window/$defs/wall_clock_window",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/evaluation_window/$defs/wall_clock_window"],
		])
	})

	#metric_query: close({
		metric?: matchN(1, [
			_#defs."/$defs/metric_query/$defs/metric",
			list.MaxItems(1) & [..._#defs."/$defs/metric_query/$defs/metric"],
		])
		account_id?:  string
		expression?:  string
		id!:          string
		label?:       string
		period?:      number
		return_data?: bool
	})

	#warm_up_configuration: close({
		only_start_evaluating_after_warm_up_period_ends?: bool
		warm_up_period_duration_in_minutes!:              number
	})

	_#defs: "/$defs/evaluation_criteria/$defs/promql_criteria": close({
		pending_period?:  number
		query!:           string
		recovery_period?: number
	})

	_#defs: "/$defs/evaluation_window/$defs/wall_clock_window": close({timezone?: string})

	_#defs: "/$defs/metric_query/$defs/metric": close({
		dimensions?: [string]: string
		metric_name!: string
		namespace?:   string
		period!:      number
		stat!:        string
		unit?:        string
	})
}
