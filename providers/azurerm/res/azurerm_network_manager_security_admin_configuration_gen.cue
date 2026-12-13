package res

azurerm_network_manager_security_admin_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_security_admin_configuration")
	close({
		timeouts?: #timeouts

		// A list of network intent policy based services. Exactly one value should be
		// set. The `All` option requires
		// `Microsoft.Network/AllowAdminRulesOnNipBasedServices` feature registration
		// to Subscription. See [this
		// document](https://learn.microsoft.com/azure/virtual-network-manager/concept-security-admins#network-intent-policies-and-security-admin-rules)
		// for more information.
		apply_on_network_intent_policy_based_services?: [...string]

		// A description of the Security Admin Configuration.
		description?: string
		id?:          string

		// The name which should be used for this Network Manager Security Admin Configuration.
		name!: string

		// The ID of the Network Manager Security Admin Configuration.
		network_manager_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
