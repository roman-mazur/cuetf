package res

import "list"

azurerm_resource_group_policy_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_resource_group_policy_assignment")
	close({
		identity?:               matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		non_compliance_message?: matchN(1, [#non_compliance_message, [...#non_compliance_message]])
		overrides?:              matchN(1, [#overrides, [...#overrides]])
		resource_selectors?:     matchN(1, [#resource_selectors, [...#resource_selectors]])
		timeouts?:               #timeouts

		// The description of the Policy Assignment.
		description?: string

		// The display name of the Policy Assignment.
		display_name?: string

		// Whether to enforce the policy.
		enforce?: bool
		id?:      string

		// The Azure Region in which to provision the resource.
		location?: string

		// A JSON string representing additional metadata to include.
		metadata?: string

		// The name which should be used for this Policy Assignment.
		name!: string

		// A list of resource scopes (for example a Subscription, or a Resource Group)
		// that are excluded from this policy.
		not_scopes?: [...string]

		// A JSON mapping of any parameters for this policy.
		parameters?: string

		// The ID of the Policy Definition or Policy Definition Set.
		policy_definition_id!: string

		// The ID of the Resource Group where this Policy Assignment should be created.
		resource_group_id!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#non_compliance_message: close({
		// The non-compliance message text. When assigning policy sets (initiatives),
		// unless `policy_definition_reference_id` is specified then this message will
		// be the default for all policies.
		content!: string

		// When assigning policy sets (initiatives), this is the ID of the policy
		// definition that the non-compliance message applies to.
		policy_definition_reference_id?: string
	})

	#overrides: close({
		selectors?: matchN(1, [
			_#defs."/$defs/overrides/$defs/selectors",
			[..._#defs."/$defs/overrides/$defs/selectors"],
		])

		// The value to override the policy property. Possible values for `policyEffect`
		// override are listed [policy
		// effects](https://learn.microsoft.com/azure/governance/policy/concepts/effects).
		value!: string
	})

	#resource_selectors: close({
		selectors!: matchN(1, [
			_#defs."/$defs/resource_selectors/$defs/selectors",
			list.MinItems(1) & [..._#defs."/$defs/resource_selectors/$defs/selectors"],
		])

		// The name of the resource selector.
		name?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/overrides/$defs/selectors": close({
		// A list of policy reference ID values to filter in. Cannot be used with `not_in`.
		in?: [...string]

		// The characteristic which will narrow down the set of evaluated resources.
		kind?: string

		// A list of policy reference ID values to filter out. Cannot be used with `in`.
		not_in?: [...string]
	})

	_#defs: "/$defs/resource_selectors/$defs/selectors": close({
		// A list of allowed values for the specified kind. Cannot be used with
		// `not_in`. Can contain up to 50 values.
		in?: [...string]

		// The characteristic which will narrow down the set of evaluated resources.
		kind!: string

		// A list of not-allowed values for the specified kind. Cannot be used with
		// `in`. Can contain up to 50 values.
		not_in?: [...string]
	})
}
