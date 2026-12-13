package res

import "list"

azurerm_security_center_automation: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_security_center_automation")
	close({
		action!:   matchN(1, [#action, list.MinItems(1) & [...#action]])
		source!:   matchN(1, [#source, list.MinItems(1) & [...#source]])
		timeouts?: #timeouts

		// The description for the Security Center Automation.
		description?: string

		// Boolean to enable or disable this Security Center Automation.
		enabled?: bool
		id?:      string

		// The Azure Region where the Security Center Automation should exist.
		location!: string

		// The name which should be used for this Security Center Automation.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A list of scopes on which the automation logic is applied, at least one is
		// required. Supported scopes are a subscription (in this format
		// `/subscriptions/00000000-0000-0000-0000-000000000000`) or a Resource Group
		// under that subscription (in the format
		// `/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example`).
		// The automation will only apply on defined scopes.
		scopes!: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#action: close({
		// A connection string to send data to the target Event Hub namespace, this
		// should include a key with send permissions.
		connection_string?: string

		// The resource ID of the target Logic App, Event Hub namespace or Log Analytics Workspace.
		resource_id!: string

		// The callback URL to trigger the Logic App that will receive and process data
		// sent by this automation. This can be found in the Azure Portal under "See
		// trigger history".
		trigger_url?: string

		// Type of Azure resource to send data to.
		type!: string
	})

	#source: close({
		rule_set?: matchN(1, [_#defs."/$defs/source/$defs/rule_set", [..._#defs."/$defs/source/$defs/rule_set"]])

		// Type of data that will trigger this automation. Note: Assessments are also
		// referred to as recommendations.
		event_source!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/source/$defs/rule_set": close({
		rule!: matchN(1, [
			_#defs."/$defs/source/$defs/rule_set/$defs/rule",
			list.MinItems(1) & [..._#defs."/$defs/source/$defs/rule_set/$defs/rule"],
		])
	})

	_#defs: "/$defs/source/$defs/rule_set/$defs/rule": close({
		// A value that will be compared with the value in `property_path`.
		expected_value!: string

		// The comparison operator to use, must be one of: `Contains`, `EndsWith`,
		// `Equals`, `GreaterThan`, `GreaterThanOrEqualTo`, `LesserThan`,
		// `LesserThanOrEqualTo`, `NotEquals`, `StartsWith`.
		operator!: string

		// The JPath of the entity model property that should be checked.
		property_path!: string

		// The data type of the compared operands, must be one of: `Integer`, `String`,
		// `Boolean` or `Number`.
		property_type!: string
	})
}
