package res

import "list"

azurerm_chaos_studio_experiment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_chaos_studio_experiment")
	close({
		identity?:  matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		selectors!: matchN(1, [#selectors, list.MinItems(1) & [...#selectors]])
		steps!:     matchN(1, [#steps, list.MinItems(1) & [...#steps]])
		timeouts?:  #timeouts
		id?:        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Chaos Studio Experiment.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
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

	#selectors: close({
		// A list of Chaos Studio Target IDs that should be part of this Selector.
		chaos_studio_target_ids!: [...string]

		// The name of this Selector.
		name!: string
	})

	#steps: close({
		branch!: matchN(1, [
			_#defs."/$defs/steps/$defs/branch",
			list.MinItems(1) & [..._#defs."/$defs/steps/$defs/branch"],
		])

		// The name of the Step.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/steps/$defs/branch": close({
		actions!: matchN(1, [
			_#defs."/$defs/steps/$defs/branch/$defs/actions",
			list.MinItems(1) & [..._#defs."/$defs/steps/$defs/branch/$defs/actions"],
		])

		// The name of the branch.
		name!: string
	})

	_#defs: "/$defs/steps/$defs/branch/$defs/actions": close({
		// The type of action that should be added to the experiment.
		action_type!: string

		// An ISO8601 formatted string specifying the duration for a `delay` or `continuous` action.
		duration?: string

		// A key-value map of additional parameters to configure the action. The values
		// that are accepted by this depend on the `urn` i.e. the capability/fault that
		// is applied.
		parameters?: [string]: string

		// The name of the Selector to which this action should apply to. This must be
		// specified if the `action_type` is `continuous` or `discrete`.
		selector_name?: string

		// The Unique Resource Name of the action, this value is provided by the
		// `azurerm_chaos_studio_capability` resource e.g.
		// `azurerm_chaos_studio_capability.example.urn`. This must be specified if the
		// `action_type` is `continuous` or `discrete`.
		urn?: string
	})
}
