package res

import "list"

azurerm_lighthouse_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lighthouse_definition")
	close({
		authorization!:          matchN(1, [#authorization, list.MinItems(1) & [...#authorization]])
		eligible_authorization?: matchN(1, [#eligible_authorization, [...#eligible_authorization]])
		plan?:                   matchN(1, [#plan, list.MaxItems(1) & [...#plan]])
		timeouts?:               #timeouts

		// A description of the Lighthouse Definition.
		description?: string
		id?:          string

		// A unique UUID/GUID which identifies this lighthouse definition - one will be
		// generated if not specified.
		lighthouse_definition_id?: string

		// The ID of the managing tenant.
		managing_tenant_id!: string

		// The name of the Lighthouse Definition.
		name!: string

		// The ID of the managed subscription.
		scope!: string
	})

	#authorization: close({
		// The set of Role Definition IDs which define all the permissions that the principal ID can assign.
		delegated_role_definition_ids?: [...string]

		// The display name of the security group/Service Principal/user that would be
		// assigned permissions to the projected subscription.
		principal_display_name?: string

		// Principal ID of the security group/Service Principal/user that would be
		// assigned permissions to the projected subscription.
		principal_id!: string

		// The Role Definition identifier. This role will define the permissions that
		// are granted to the principal. This cannot be an `Owner` role.
		role_definition_id!: string
	})

	#eligible_authorization: close({
		just_in_time_access_policy?: matchN(1, [
			_#defs."/$defs/eligible_authorization/$defs/just_in_time_access_policy",
			list.MaxItems(1) & [..._#defs."/$defs/eligible_authorization/$defs/just_in_time_access_policy"],
		])

		// The display name of the Azure Active Directory Principal.
		principal_display_name?: string

		// Principal ID of the security group/Service Principal/user that would be
		// assigned permissions to the projected subscription.
		principal_id!: string

		// The Principal ID of the Azure built-in role that defines the permissions that
		// the Azure Active Directory will have on the projected scope.
		role_definition_id!: string
	})

	#plan: close({
		// The plan name of the marketplace offer.
		name!: string

		// The product code of the plan.
		product!: string

		// The publisher ID of the plan.
		publisher!: string

		// The version of the plan.
		version!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/eligible_authorization/$defs/just_in_time_access_policy": close({
		approver?: matchN(1, [
			_#defs."/$defs/eligible_authorization/$defs/just_in_time_access_policy/$defs/approver",
			[..._#defs."/$defs/eligible_authorization/$defs/just_in_time_access_policy/$defs/approver"],
		])

		// The maximum access duration in ISO 8601 format for just-in-time access requests.
		maximum_activation_duration?: string

		// The multi-factor authorization provider to be used for just-in-time access requests.
		multi_factor_auth_provider?: string
	})

	_#defs: "/$defs/eligible_authorization/$defs/just_in_time_access_policy/$defs/approver": close({
		// The display name of the Azure Active Directory Principal for the approver.
		principal_display_name?: string

		// The Principal ID of the Azure Active Directory principal for the approver.
		principal_id!: string
	})
}
