package res

import "list"

azurerm_monitor_activity_log_alert: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_activity_log_alert")
	close({
		action?:   matchN(1, [#action, [...#action]])
		criteria!: matchN(1, [#criteria, list.MaxItems(1) & list.MinItems(1) & [...#criteria]])
		timeouts?: #timeouts

		// The description of this activity log alert.
		description?: string

		// Whether this Activity Log Alert should be enabled.
		enabled?: bool
		id?:      string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the activity log alert.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Scope at which the Activity Log should be applied. A list of strings
		// which could be a Resource Group, or a subscription, or a resource ID (such
		// as a Storage Account).
		scopes!: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#action: close({
		// The ID of the Action Group can be sourced from [the
		// `azurerm_monitor_action_group` resource](./monitor_action_group.html).
		action_group_id!: string

		// The map of custom string properties to include with the post operation. These
		// data are appended to the webhook payload.
		webhook_properties?: [string]: string
	})

	#criteria: close({
		resource_health?: matchN(1, [
			_#defs."/$defs/criteria/$defs/resource_health",
			list.MaxItems(1) & [..._#defs."/$defs/criteria/$defs/resource_health"],
		])
		service_health?: matchN(1, [
			_#defs."/$defs/criteria/$defs/service_health",
			list.MaxItems(1) & [..._#defs."/$defs/criteria/$defs/service_health"],
		])

		// The email address or Azure Active Directory identifier of the user who performed the operation.
		caller?: string

		// The category of the operation.
		category!: string

		// The severity level of the event.
		level?: string

		// A list of severity level of the event.
		levels?: [...string]

		// The Resource Manager Role-Based Access Control operation name. Supported
		// operation should be of the form:
		// `<resourceProvider>/<resourceType>/<operation>`.
		operation_name?: string

		// The recommendation category of the event.
		recommendation_category?: string

		// The recommendation impact of the event.
		recommendation_impact?: string

		// The recommendation type of the event.
		recommendation_type?: string

		// The name of Resource Group monitored by the activity log alert.
		resource_group?: string

		// A list of names of Resource Groups monitored by the activity log alert.
		resource_groups?: [...string]

		// The specific resource monitored by the activity log alert.
		resource_id?: string

		// A list of specific resources monitored by the activity log alert.
		resource_ids?: [...string]

		// The name of the Resource Provider monitored by the activity log alert.
		resource_provider?: string

		// A list of names of Resource Providers monitored by the activity log alert.
		resource_providers?: [...string]

		// The resource type monitored by the activity log alert.
		resource_type?: string

		// A list of resource types monitored by the activity log alert.
		resource_types?: [...string]

		// The status of the event. For example, `Started`, `Failed`, or `Succeeded`.
		status?: string

		// A list of status of the event. For example, `Started`, `Failed`, or `Succeeded`.
		statuses?: [...string]

		// The sub status of the event.
		sub_status?: string

		// A list of sub status of the event.
		sub_statuses?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/criteria/$defs/resource_health": close({
		// The current resource health statuses that will log an alert.
		current?: [...string]

		// The previous resource health statuses that will log an alert.
		previous?: [...string]

		// The reason that will log an alert.
		reason?: [...string]
	})

	_#defs: "/$defs/criteria/$defs/service_health": close({
		// Events this alert will monitor.
		events?: [...string]

		// Locations this alert will monitor. For example, `West Europe`.
		locations?: [...string]

		// Services this alert will monitor. For example, `Activity Logs & Alerts`, `Action Groups`.
		services?: [...string]
	})
}
