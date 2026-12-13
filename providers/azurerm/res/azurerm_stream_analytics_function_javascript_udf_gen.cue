package res

import "list"

azurerm_stream_analytics_function_javascript_udf: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_function_javascript_udf")
	close({
		input!:    matchN(1, [#input, list.MinItems(1) & [...#input]])
		output!:   matchN(1, [#output, list.MaxItems(1) & list.MinItems(1) & [...#output]])
		timeouts?: #timeouts
		id?:       string

		// The name of the JavaScript UDF Function.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The JavaScript of this UDF Function.
		script!: string

		// The name of the Stream Analytics Job where this Function should be created.
		stream_analytics_job_name!: string
	})

	#input: close({
		// Whether this input parameter is a configuration parameter.
		configuration_parameter?: bool

		// The Data Type for the Input Argument of this JavaScript Function.
		type!: string
	})

	#output: close({
		// The Data Type output from this JavaScript Function.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
