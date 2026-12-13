package res

import "list"

azurerm_monitor_autoscale_setting: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_autoscale_setting")
	close({
		notification?: matchN(1, [#notification, list.MaxItems(1) & [...#notification]])
		predictive?:   matchN(1, [#predictive, list.MaxItems(1) & [...#predictive]])
		profile!:      matchN(1, [#profile, list.MaxItems(20) & list.MinItems(1) & [...#profile]])
		timeouts?:     #timeouts

		// Whether automatic scaling is enabled for the target resource.
		enabled?: bool
		id?:      string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the AutoScale Setting.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The resource ID of the resource that the autoscale setting should be added to.
		target_resource_id!: string
	})

	#notification: close({
		email?: matchN(1, [
			_#defs."/$defs/notification/$defs/email",
			list.MaxItems(1) & [..._#defs."/$defs/notification/$defs/email"],
		])
		webhook?: matchN(1, [
			_#defs."/$defs/notification/$defs/webhook",
			[..._#defs."/$defs/notification/$defs/webhook"],
		])
	})

	#predictive: close({
		// The amount of time by which instances are launched in advance.
		look_ahead_time?: string

		// The predictive scale mode.
		scale_mode!: string
	})

	#profile: close({
		capacity!: matchN(1, [
			_#defs."/$defs/profile/$defs/capacity",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/profile/$defs/capacity"],
		])
		fixed_date?: matchN(1, [
			_#defs."/$defs/profile/$defs/fixed_date",
			list.MaxItems(1) & [..._#defs."/$defs/profile/$defs/fixed_date"],
		])
		recurrence?: matchN(1, [
			_#defs."/$defs/profile/$defs/recurrence",
			list.MaxItems(1) & [..._#defs."/$defs/profile/$defs/recurrence"],
		])
		rule?: matchN(1, [
			_#defs."/$defs/profile/$defs/rule",
			list.MaxItems(10) & [..._#defs."/$defs/profile/$defs/rule"],
		])

		// The name of the profile.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/notification/$defs/email": close({
		// A list of custom email addresses to which the email notifications will be sent.
		custom_emails?: [...string]

		// Whether email notifications should be sent to the subscription administrator.
		send_to_subscription_administrator?: bool

		// Whether email notifications should be sent to the subscription co-administrator.
		send_to_subscription_co_administrator?: bool
	})

	_#defs: "/$defs/notification/$defs/webhook": close({
		// A map of settings.
		properties?: [string]: string

		// The HTTPS URI which should receive scale notifications.
		service_uri!: string
	})

	_#defs: "/$defs/profile/$defs/capacity": close({
		// The number of instances that are available for scaling if metrics are not
		// available for evaluation.
		default!: number

		// The maximum number of instances for this resource.
		maximum!: number

		// The minimum number of instances for this resource.
		minimum!: number
	})

	_#defs: "/$defs/profile/$defs/fixed_date": close({
		// The end date for the profile, formatted as an RFC3339 date string.
		end!: string

		// The start date for the profile, formatted as an RFC3339 date string.
		start!: string

		// The Time Zone of the `start` and `end` times. A list of [possible values can
		// be found
		// here](https://learn.microsoft.com/rest/api/monitor/autoscale-settings/create-or-update?view=rest-monitor-2022-10-01&tabs=HTTP#recurrentschedule).
		timezone?: string
	})

	_#defs: "/$defs/profile/$defs/recurrence": close({
		// A list of days that this profile takes effect on.
		days!: [...string]

		// A list containing a single item, which specifies the Hour interval at which
		// this recurrence should be triggered (in 24-hour time).
		hours!: [...number]

		// A list containing a single item which specifies the Minute interval at which
		// this recurrence should be triggered.
		minutes!: [...number]

		// The Time Zone used for the `hours` field. A list of [possible values can be
		// found
		// here](https://learn.microsoft.com/rest/api/monitor/autoscale-settings/create-or-update?view=rest-monitor-2022-10-01&tabs=HTTP#recurrentschedule).
		timezone?: string
	})

	_#defs: "/$defs/profile/$defs/rule": close({
		metric_trigger!: matchN(1, [
			_#defs."/$defs/profile/$defs/rule/$defs/metric_trigger",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/profile/$defs/rule/$defs/metric_trigger"],
		])
		scale_action!: matchN(1, [
			_#defs."/$defs/profile/$defs/rule/$defs/scale_action",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/profile/$defs/rule/$defs/scale_action"],
		])
	})

	_#defs: "/$defs/profile/$defs/rule/$defs/metric_trigger": close({
		dimensions?: matchN(1, [
			_#defs."/$defs/profile/$defs/rule/$defs/metric_trigger/$defs/dimensions",
			[..._#defs."/$defs/profile/$defs/rule/$defs/metric_trigger/$defs/dimensions"],
		])

		// Whether to enable metric divide by instance count.
		divide_by_instance_count?: bool

		// The name of the metric that defines what the rule monitors, such as
		// `Percentage CPU` for `Virtual Machine Scale Sets` and `CpuPercentage` for
		// `App Service Plan`.
		metric_name!: string

		// The namespace of the metric that defines what the rule monitors, such as
		// `microsoft.compute/virtualmachinescalesets` for `Virtual Machine Scale
		// Sets`.
		metric_namespace?: string

		// The ID of the Resource which the Rule monitors.
		metric_resource_id!: string

		// The operator used to compare the metric data and threshold.
		operator!: string

		// How the metrics from multiple instances are combined.
		statistic!: string

		// The threshold of the metric that triggers the scale action.
		threshold!: number

		// How the data that's collected should be combined over time.
		time_aggregation!: string

		// The granularity of metrics that the rule monitors, which must be one of the
		// pre-defined values returned from the metric definitions for the metric. This
		// value must be between 1 minute and 12 hours and be formatted as an ISO 8601
		// string.
		time_grain!: string

		// The time range for which data is collected, which must be greater than the
		// delay in metric collection (which varies from resource to resource). This
		// value must be between 5 minutes and 12 hours and be formatted as an ISO 8601
		// string.
		time_window!: string
	})

	_#defs: "/$defs/profile/$defs/rule/$defs/metric_trigger/$defs/dimensions": close({
		// The name of the dimension.
		name!: string

		// The dimension operator. `Equals` means being equal to any of the values.
		// `NotEquals` means being not equal to any of the values.
		operator!: string

		// A list of dimension values.
		values!: [...string]
	})

	_#defs: "/$defs/profile/$defs/rule/$defs/scale_action": close({
		// The amount of time to wait since the last scaling action before this action occurs.
		cooldown!: string

		// The scale direction.
		direction!: string

		// The type of action that should occur.
		type!: string

		// The number of instances involved in the scaling action.
		value!: number
	})
}
