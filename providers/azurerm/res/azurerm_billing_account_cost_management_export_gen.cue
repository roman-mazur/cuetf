package res

import "list"

azurerm_billing_account_cost_management_export: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_billing_account_cost_management_export")
	close({
		export_data_options!: matchN(1, [
			#export_data_options,
			list.MaxItems(1) & list.MinItems(1) & [...#export_data_options],
		])
		export_data_storage_location!: matchN(1, [
			#export_data_storage_location,
			list.MaxItems(1) & list.MinItems(1) & [...#export_data_storage_location],
		])
		timeouts?: #timeouts

		// Whether the cost management export is active.
		active?: bool

		// The ID of the billing account on which to create an export.
		billing_account_id!: string

		// Format for export.
		file_format?: string
		id?:          string

		// The name of the Cost Management Export.
		name!: string

		// The date the export will stop capturing information.
		recurrence_period_end_date!: string

		// The date the export will start capturing information.
		recurrence_period_start_date!: string

		// How often the request information will be exported.
		recurrence_type!: string
	})

	#export_data_options: close({
		// The time frame for pulling date for the query. If custom, then a specific
		// time period must be provided.
		time_frame!: string

		// The type of the query.
		type!: string
	})

	#export_data_storage_location: close({
		// The Resource Manager ID of the container where exports will be uploaded.
		container_id!: string

		// The path of the directory where exports will be uploaded.
		root_folder_path!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
