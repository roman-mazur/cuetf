package res

import "list"

azurerm_pim_eligible_role_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_pim_eligible_role_assignment")
	close({
		schedule?: matchN(1, [#schedule, list.MaxItems(1) & [...#schedule]])
		ticket?:   matchN(1, [#ticket, list.MaxItems(1) & [...#ticket]])
		timeouts?: #timeouts

		// The condition that limits the resources that the role can be assigned to. See
		// the [official conditions
		// documentation](https://learn.microsoft.com/azure/role-based-access-control/conditions-overview#what-are-role-assignment-conditions)
		// for details.
		condition?: string

		// The version of the condition.
		condition_version?: string
		id?:                string

		// The justification of the Role Assignment.
		justification?: string

		// Object ID of the principal for this eligible Role Assignment.
		principal_id!: string

		// Type of principal to which the role will be assigned.
		principal_type?: string

		// The Role Definition ID for this eligible Role Assignment.
		role_definition_id!: string

		// The scope for this eligible Role Assignment, should be a valid resource ID.
		scope!: string
	})

	#schedule: close({
		expiration?: matchN(1, [
			_#defs."/$defs/schedule/$defs/expiration",
			list.MaxItems(1) & [..._#defs."/$defs/schedule/$defs/expiration"],
		])

		// The start date/time of the Role Assignment.
		start_date_time?: string
	})

	#ticket: close({
		// User-supplied ticket number to be included with the request.
		number?: string

		// User-supplied ticket system name to be included with the request.
		system?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})

	_#defs: "/$defs/schedule/$defs/expiration": close({
		// The duration of the Role Assignment in days.
		duration_days?: number

		// The duration of the Role Assignment in hours.
		duration_hours?: number

		// The end date/time of the Role Assignment.
		end_date_time?: string
	})
}
