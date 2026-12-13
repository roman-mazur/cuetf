package res

import "list"

azurerm_monitor_smart_detector_alert_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_smart_detector_alert_rule")
	close({
		action_group!: matchN(1, [#action_group, list.MaxItems(1) & list.MinItems(1) & [...#action_group]])
		timeouts?:     #timeouts

		// A description for the Smart Detector Alert Rule.
		description?: string

		// The Built-In Smart Detector type that this alert rule will use.
		detector_type!: string

		// Whether the Smart Detector Alert Rule is enabled.
		enabled?: bool

		// The frequency of this Smart Detector Alert Rule in ISO8601 format.
		frequency!: string
		id?:        string

		// The name of the Monitor Smart Detector Alert Rule.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The scopes of this Smart Detector Alert Rule.
		scope_resource_ids!: [...string]

		// The severity of this Smart Detector Alert Rule.
		severity!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The duration (in ISO8601 format) to wait before notifying on the alert rule again.
		throttling_duration?: string
	})

	#action_group: close({
		// A custom email subject if Email Receiver is specified in Monitor Action Group resource.
		email_subject?: string

		// The action group IDs.
		ids!: [...string]

		// A JSON String which Specifies the custom webhook payload if Webhook Receiver
		// is specified in Monitor Action Group resource.
		webhook_payload?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
