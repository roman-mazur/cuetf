package data

azurerm_dynatrace_monitor: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dynatrace_monitor")
	close({
		timeouts?:               #timeouts
		environment_properties?: [...close({environment_info?: [...close({environment_id?: string})]})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// Flag specifying the Marketplace Subscription Status of the resource. If
		// payment is not made in time, the resource will go in Suspended state.
		marketplace_subscription?: string
		identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// Flag specifying if the resource monitoring is enabled or disabled.
		monitoring_enabled?: bool

		// Name of the Dynatrace monitor.
		name!: string

		// Billing plan information.
		plan?: [...close({
			billing_cycle?:  string
			effective_date?: string
			plan?:           string
			usage_type?:     string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// User's information.
		user?: [...close({
			country?:      string
			email?:        string
			first_name?:   string
			last_name?:    string
			phone_number?: string
		})]
	})

	#timeouts: close({read?: string})
}
