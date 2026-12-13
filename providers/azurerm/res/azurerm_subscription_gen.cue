package res

azurerm_subscription: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_subscription")
	close({
		timeouts?: #timeouts

		// The Alias name for the subscription. Terraform will generate a new GUID if this is not supplied.
		alias?: string

		// The Azure Billing Scope ID. Can be a Microsoft Customer Account Billing Scope
		// ID, a Microsoft Partner Account Billing Scope ID or an Enrollment Billing
		// Scope ID.
		billing_scope_id?: string
		id?:               string

		// The ID of the Subscription.
		subscription_id?: string

		// The name of the Subscription. This is the Display Name in the portal.
		subscription_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Tenant to which the subscription belongs.
		tenant_id?: string

		// The workload type of the Subscription.
		workload?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
