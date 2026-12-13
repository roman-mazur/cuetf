package res

azurerm_sentinel_automation_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_automation_rule")
	close({
		action_incident?:      matchN(1, [#action_incident, [...#action_incident]])
		action_incident_task?: matchN(1, [#action_incident_task, [...#action_incident_task]])
		action_playbook?:      matchN(1, [#action_playbook, [...#action_playbook]])
		timeouts?:             #timeouts

		// A JSON array of one or more condition JSON objects as is defined
		// [here](https://learn.microsoft.com/rest/api/securityinsights/preview/automation-rules/create-or-update?tabs=HTTP#automationruletriggeringlogic).
		condition_json?: string

		// The display name which should be used for this Sentinel Automation Rule.
		display_name!: string

		// Whether this Sentinel Automation Rule is enabled.
		enabled?: bool

		// The time in RFC3339 format of kind `UTC` that determines when this Automation
		// Rule should expire and be disabled.
		expiration?: string
		id?:         string

		// The ID of the Log Analytics Workspace where this Sentinel applies to.
		log_analytics_workspace_id!: string

		// The UUID which should be used for this Sentinel Automation Rule.
		name!: string

		// The order of this Sentinel Automation Rule.
		order!: number

		// What triggers this automation rule.
		triggers_on?: string

		// When this automation rule will be triggered.
		triggers_when?: string
	})

	#action_incident: close({
		// The classification of the incident, when closing it.
		classification?: string

		// The comment why the incident is to be closed.
		classification_comment?: string

		// A list of labels to add to the incident.
		labels?: [...string]

		// The execution order of this action.
		order!: number

		// The object ID of the entity this incident is assigned to.
		owner_id?: string

		// The severity to add to the incident.
		severity?: string

		// The status to set to the incident.
		status?: string
	})

	#action_incident_task: close({
		// The description of the incident task.
		description?: string

		// The execution order of this action.
		order!: number

		// The title of the incident task.
		title!: string
	})

	#action_playbook: close({
		// The ID of the Logic App that defines the playbook's logic.
		logic_app_id!: string

		// The execution order of this action.
		order!: number

		// The ID of the Tenant that owns the playbook.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
