package res

import "list"

azurerm_log_analytics_solution: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_solution")
	close({
		plan!:     matchN(1, [#plan, list.MaxItems(1) & list.MinItems(1) & [...#plan]])
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the solution to be deployed. See [here for
		// options](https://learn.microsoft.com/azure/log-analytics/log-analytics-add-solutions).
		solution_name!:       string
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The full name of the Log Analytics Workspace with which the solution will be linked.
		workspace_name!: string

		// The full resource ID of the Log Analytics Workspace with which the solution will be linked.
		workspace_resource_id!: string
	})

	#plan: close({
		name?:           string
		product!:        string
		promotion_code?: string
		publisher!:      string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
