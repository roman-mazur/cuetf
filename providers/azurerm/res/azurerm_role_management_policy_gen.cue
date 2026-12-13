package res

import "list"

azurerm_role_management_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_role_management_policy")
	close({
		activation_rules?: matchN(1, [#activation_rules, list.MaxItems(1) & [...#activation_rules]])
		active_assignment_rules?: matchN(1, [#active_assignment_rules, list.MaxItems(1) & [...#active_assignment_rules]])
		eligible_assignment_rules?: matchN(1, [
			#eligible_assignment_rules,
			list.MaxItems(1) & [...#eligible_assignment_rules],
		])
		notification_rules?: matchN(1, [#notification_rules, list.MaxItems(1) & [...#notification_rules]])
		timeouts?:           #timeouts

		// The description of this policy.
		description?: string
		id?:          string

		// The name of this policy, which is typically a UUID and may change over time.
		name?: string

		// The scoped Role Definition ID of the role for which this policy will apply.
		role_definition_id!: string

		// The scope to which this Role Management Policy will apply. Can refer to a
		// Management Group, a subscription, a Resource Group or a resource.
		scope!: string
	})

	#activation_rules: close({
		approval_stage?: matchN(1, [
			_#defs."/$defs/activation_rules/$defs/approval_stage",
			list.MaxItems(1) & [..._#defs."/$defs/activation_rules/$defs/approval_stage"],
		])

		// The maximum length of time an activated role can be valid, in an ISO8601
		// Duration format (e.g. `PT8H`).
		maximum_duration?: string

		// Whether approval is required for activation. If `true` an `approval_stage`
		// block must be provided.
		require_approval?: bool

		// Whether a justification is required during activation of the role.
		require_justification?: bool

		// Whether multi-factor authentication is required to activate the role.
		require_multifactor_authentication?: bool

		// Whether ticket information is required during activation of the role.
		require_ticket_info?: bool

		// The Entra ID Conditional Access context that must be present for activation.
		required_conditional_access_authentication_context?: string
	})

	#active_assignment_rules: close({
		// Whether an assignment must have an expiry date. `false` allows permanent assignment.
		expiration_required?: bool

		// The maximum length of time an assignment can be valid, as an ISO8601 duration.
		expire_after?: string

		// Whether a justification is required to create new assignments.
		require_justification?: bool

		// Whether multi-factor authentication is required to create new assignments.
		require_multifactor_authentication?: bool

		// Whether ticket information is required to create new assignments.
		require_ticket_info?: bool
	})

	#eligible_assignment_rules: close({
		// Whether an assignment must have an expiry date. `false` allows permanent assignment.
		expiration_required?: bool

		// The maximum length of time an assignment can be valid, as an ISO8601 duration.
		expire_after?: string
	})

	#notification_rules: close({
		active_assignments?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/active_assignments",
			list.MaxItems(1) & [..._#defs."/$defs/notification_rules/$defs/active_assignments"],
		])
		eligible_activations?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/eligible_activations",
			list.MaxItems(1) & [..._#defs."/$defs/notification_rules/$defs/eligible_activations"],
		])
		eligible_assignments?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/eligible_assignments",
			list.MaxItems(1) & [..._#defs."/$defs/notification_rules/$defs/eligible_assignments"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/activation_rules/$defs/approval_stage": close({
		primary_approver!: matchN(1, [
			_#defs."/$defs/activation_rules/$defs/approval_stage/$defs/primary_approver",
			list.MinItems(1) & [..._#defs."/$defs/activation_rules/$defs/approval_stage/$defs/primary_approver"],
		])
	})

	_#defs: "/$defs/activation_rules/$defs/approval_stage/$defs/primary_approver": close({
		// The ID of the object which will act as an approver.
		object_id!: string

		// The type of object acting as an approver.
		type!: string
	})

	_#defs: "/$defs/notification_rules/$defs/active_assignments": close({
		admin_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/active_assignments/$defs/admin_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/active_assignments/$defs/admin_notifications"
			],
		])
		approver_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/active_assignments/$defs/approver_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/active_assignments/$defs/approver_notifications"
			],
		])
		assignee_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/active_assignments/$defs/assignee_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/active_assignments/$defs/assignee_notifications"
			],
		])
	})

	_#defs: "/$defs/notification_rules/$defs/active_assignments/$defs/admin_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})

	_#defs: "/$defs/notification_rules/$defs/active_assignments/$defs/approver_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})

	_#defs: "/$defs/notification_rules/$defs/active_assignments/$defs/assignee_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})

	_#defs: "/$defs/notification_rules/$defs/eligible_activations": close({
		admin_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/eligible_activations/$defs/admin_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/eligible_activations/$defs/admin_notifications"
			],
		])
		approver_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/eligible_activations/$defs/approver_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/eligible_activations/$defs/approver_notifications"
			],
		])
		assignee_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/eligible_activations/$defs/assignee_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/eligible_activations/$defs/assignee_notifications"
			],
		])
	})

	_#defs: "/$defs/notification_rules/$defs/eligible_activations/$defs/admin_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})

	_#defs: "/$defs/notification_rules/$defs/eligible_activations/$defs/approver_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})

	_#defs: "/$defs/notification_rules/$defs/eligible_activations/$defs/assignee_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})

	_#defs: "/$defs/notification_rules/$defs/eligible_assignments": close({
		admin_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/eligible_assignments/$defs/admin_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/eligible_assignments/$defs/admin_notifications"
			],
		])
		approver_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/eligible_assignments/$defs/approver_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/eligible_assignments/$defs/approver_notifications"
			],
		])
		assignee_notifications?: matchN(1, [
			_#defs."/$defs/notification_rules/$defs/eligible_assignments/$defs/assignee_notifications",
			list.MaxItems(1) & [
				..._#defs."/$defs/notification_rules/$defs/eligible_assignments/$defs/assignee_notifications"
			],
		])
	})

	_#defs: "/$defs/notification_rules/$defs/eligible_assignments/$defs/admin_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})

	_#defs: "/$defs/notification_rules/$defs/eligible_assignments/$defs/approver_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})

	_#defs: "/$defs/notification_rules/$defs/eligible_assignments/$defs/assignee_notifications": close({
		// A list of additional email addresses that will receive these notifications.
		additional_recipients?: [...string]

		// Whether the default recipients should receive these notifications.
		default_recipients!: bool

		// What level of notifications should be sent.
		notification_level!: string
	})
}
