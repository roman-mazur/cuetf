package res

import "list"

azurerm_resource_group_cost_management_view: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_resource_group_cost_management_view")
	close({
		dataset!:  matchN(1, [#dataset, list.MaxItems(1) & list.MinItems(1) & [...#dataset]])
		kpi?:      matchN(1, [#kpi, [...#kpi]])
		pivot?:    matchN(1, [#pivot, [...#pivot]])
		timeouts?: #timeouts

		// Whether the costs data in the Cost Management View are accumulated over time.
		accumulated!: bool

		// Chart type of the main view in Cost Analysis.
		chart_type!: string

		// User visible input name of the Cost Management View.
		display_name!: string
		id?:           string

		// The name which should be used for this Cost Management View for a Resource Group.
		name!: string

		// The type of the report.
		report_type!: string

		// The ID of the Resource Group this View is scoped to.
		resource_group_id!: string

		// The time frame for pulling data for the report.
		timeframe!: string
	})

	#dataset: close({
		aggregation!: matchN(1, [
			_#defs."/$defs/dataset/$defs/aggregation",
			list.MinItems(1) & [..._#defs."/$defs/dataset/$defs/aggregation"],
		])
		grouping?: matchN(1, [_#defs."/$defs/dataset/$defs/grouping", [..._#defs."/$defs/dataset/$defs/grouping"]])
		sorting?:  matchN(1, [_#defs."/$defs/dataset/$defs/sorting", [..._#defs."/$defs/dataset/$defs/sorting"]])

		// The granularity of the rows in the report.
		granularity!: string
	})

	#kpi: close({
		// KPI type.
		type!: string
	})

	#pivot: close({
		// The name of the column which should be used for this sub-view in the Cost Analysis UI.
		name!: string

		// The data type to show in this sub-view.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/dataset/$defs/aggregation": close({
		// The name of the column to aggregate.
		column_name!: string

		// The name which should be used for this aggregation.
		name!: string
	})

	_#defs: "/$defs/dataset/$defs/grouping": close({
		// The name of the column to group.
		name!: string

		// The type of column.
		type!: string
	})

	_#defs: "/$defs/dataset/$defs/sorting": close({
		// Direction of sort.
		direction!: string

		// The name of the column to sort.
		name!: string
	})
}
