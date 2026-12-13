package res

azurerm_data_factory_pipeline: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_pipeline")
	close({
		timeouts?: #timeouts

		// A JSON object that contains the activities that will be associated with the
		// Data Factory Pipeline.
		activities_json?: string

		// List of tags that can be used for describing the Data Factory Pipeline.
		annotations?: [...string]

		// The max number of concurrent runs for the Data Factory Pipeline.
		concurrency?: number

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Pipeline.
		description?: string

		// The folder that this Pipeline is in. If not specified, the Pipeline will
		// appear at the root level.
		folder?: string
		id?:     string

		// The TimeSpan value after which an Azure Monitoring Metric is fired.
		monitor_metrics_after_duration?: string

		// The name of the Data Factory Pipeline. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Pipeline.
		parameters?: [string]: string

		// A map of variables to associate with the Data Factory Pipeline.
		variables?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
