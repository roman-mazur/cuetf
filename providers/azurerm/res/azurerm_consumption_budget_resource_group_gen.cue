package res

import "list"

azurerm_consumption_budget_resource_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_consumption_budget_resource_group")
	close({
		filter?:       matchN(1, [#filter, list.MaxItems(1) & [...#filter]])
		notification!: matchN(1, [#notification, list.MinItems(1) & [...#notification]])
		time_period!:  matchN(1, [#time_period, list.MaxItems(1) & list.MinItems(1) & [...#time_period]])
		timeouts?:     #timeouts

		// The total amount of cost to track with the budget.
		amount!: number

		// The ETag of the Consumption Budget.
		etag?: string
		id?:   string

		// The name which should be used for this Resource Group Consumption Budget.
		name!: string

		// The ID of the Resource Group to create the consumption budget for in the form
		// of
		// /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/resourceGroup1.
		resource_group_id!: string

		// The time covered by a budget. Tracking of the amount will be reset based on the time grain.
		time_grain?: string
	})

	#filter: close({
		dimension?: matchN(1, [_#defs."/$defs/filter/$defs/dimension", [..._#defs."/$defs/filter/$defs/dimension"]])
		tag?:       matchN(1, [_#defs."/$defs/filter/$defs/tag", [..._#defs."/$defs/filter/$defs/tag"]])
	})

	#notification: close({
		// A list of email addresses to send the budget notification to when the threshold is exceeded.
		contact_emails?: [...string]

		// A list of Action Group IDs to send the budget notification to when the threshold is exceeded.
		contact_groups?: [...string]

		// A list of contact roles to send the budget notification to when the threshold is exceeded.
		contact_roles?: [...string]

		// Whether the notification is enabled.
		enabled?: bool

		// The comparison operator for the notification.
		operator!: string

		// Threshold value associated with a notification. Notification is sent when the
		// cost exceeds the threshold. This is a percentage.
		threshold!: number

		// The type of threshold for the notification. This determines whether the
		// notification is triggered by forecasted or actual costs.
		threshold_type?: string
	})

	#time_period: close({
		// The end date for the budget. If not set this will be 10 years after the start date.
		end_date?: string

		// The start date for the budget. The start date must be first of the month and
		// should be less than the end date. Budget start date must be on or after June
		// 1, 2017. Future start date should not be more than twelve months. Past start
		// date should be selected within the timegrain period.
		start_date!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/filter/$defs/dimension": close({
		// The name of the column to use for the filter.
		name!: string

		// The operator to use for comparison.
		operator?: string

		// A list of values for the column.
		values!: [...string]
	})

	_#defs: "/$defs/filter/$defs/tag": close({
		// The name of the tag to use for the filter.
		name!: string

		// The operator to use for comparison.
		operator?: string

		// A list of values for the tag.
		values!: [...string]
	})
}
