package data

azurerm_consumption_budget_resource_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_consumption_budget_resource_group")
	close({
		timeouts?: #timeouts

		// The total amount of cost to track with the budget.
		amount?: number
		filter?: [...close({
			dimension?: [...close({
				name?:     string
				operator?: string
				values?:   [...string]
			})]
			not?: [...close({
				dimension?: [...close({
					name?:     string
					operator?: string
					values?:   [...string]
				})]
				tag?: [...close({
					name?:     string
					operator?: string
					values?:   [...string]
				})]
			})]
			tag?: [...close({
				name?:     string
				operator?: string
				values?:   [...string]
			})]
		})]

		// The name of this Consumption Budget.
		name!: string
		id?:   string

		// The ID of the subscription.
		resource_group_id!: string

		// The time covered by a budget.
		time_grain?: string
		notification?: [...close({
			contact_emails?: [...string]
			contact_groups?: [...string]
			contact_roles?:  [...string]
			enabled?:        bool
			operator?:       string
			threshold?:      number
			threshold_type?: string
		})]
		time_period?: [...close({
			end_date?:   string
			start_date?: string
		})]
	})

	#timeouts: close({read?: string})
}
