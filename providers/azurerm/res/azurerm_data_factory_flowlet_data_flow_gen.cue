package res

import "list"

azurerm_data_factory_flowlet_data_flow: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_flowlet_data_flow")
	close({
		sink?:           matchN(1, [#sink, [...#sink]])
		source?:         matchN(1, [#source, [...#source]])
		timeouts?:       #timeouts
		transformation?: matchN(1, [#transformation, [...#transformation]])

		// List of tags that can be used for describing the Data Factory Flowlet Data Flow.
		annotations?: [...string]

		// The ID of Data Factory in which to associate the Data Flow with.
		data_factory_id!: string

		// The description for the Data Factory Flowlet Data Flow.
		description?: string

		// The folder that this Data Flow is in. If not specified, the Data Flow will
		// appear at the root level.
		folder?: string
		id?:     string

		// The name of the Data Factory Flowlet Data Flow.
		name!: string

		// The script for the Data Factory Flowlet Data Flow.
		script?: string

		// The script lines for the Data Factory Flowlet Data Flow.
		script_lines?: [...string]
	})

	#sink: close({
		dataset?: matchN(1, [
			_#defs."/$defs/sink/$defs/dataset",
			list.MaxItems(1) & [..._#defs."/$defs/sink/$defs/dataset"],
		])
		flowlet?: matchN(1, [
			_#defs."/$defs/sink/$defs/flowlet",
			list.MaxItems(1) & [..._#defs."/$defs/sink/$defs/flowlet"],
		])
		linked_service?: matchN(1, [
			_#defs."/$defs/sink/$defs/linked_service",
			list.MaxItems(1) & [..._#defs."/$defs/sink/$defs/linked_service"],
		])
		rejected_linked_service?: matchN(1, [
			_#defs."/$defs/sink/$defs/rejected_linked_service",
			list.MaxItems(1) & [..._#defs."/$defs/sink/$defs/rejected_linked_service"],
		])
		schema_linked_service?: matchN(1, [
			_#defs."/$defs/sink/$defs/schema_linked_service",
			list.MaxItems(1) & [..._#defs."/$defs/sink/$defs/schema_linked_service"],
		])

		// The description for the Data Flow Source.
		description?: string

		// The name for the Data Flow Source.
		name!: string
	})

	#source: close({
		dataset?: matchN(1, [
			_#defs."/$defs/source/$defs/dataset",
			list.MaxItems(1) & [..._#defs."/$defs/source/$defs/dataset"],
		])
		flowlet?: matchN(1, [
			_#defs."/$defs/source/$defs/flowlet",
			list.MaxItems(1) & [..._#defs."/$defs/source/$defs/flowlet"],
		])
		linked_service?: matchN(1, [
			_#defs."/$defs/source/$defs/linked_service",
			list.MaxItems(1) & [..._#defs."/$defs/source/$defs/linked_service"],
		])
		rejected_linked_service?: matchN(1, [
			_#defs."/$defs/source/$defs/rejected_linked_service",
			list.MaxItems(1) & [..._#defs."/$defs/source/$defs/rejected_linked_service"],
		])
		schema_linked_service?: matchN(1, [
			_#defs."/$defs/source/$defs/schema_linked_service",
			list.MaxItems(1) & [..._#defs."/$defs/source/$defs/schema_linked_service"],
		])

		// The description for the Data Flow Source.
		description?: string

		// The name for the Data Flow Source.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#transformation: close({
		dataset?: matchN(1, [
			_#defs."/$defs/transformation/$defs/dataset",
			list.MaxItems(1) & [..._#defs."/$defs/transformation/$defs/dataset"],
		])
		flowlet?: matchN(1, [
			_#defs."/$defs/transformation/$defs/flowlet",
			list.MaxItems(1) & [..._#defs."/$defs/transformation/$defs/flowlet"],
		])
		linked_service?: matchN(1, [
			_#defs."/$defs/transformation/$defs/linked_service",
			list.MaxItems(1) & [..._#defs."/$defs/transformation/$defs/linked_service"],
		])

		// The description for the Data Flow transformation.
		description?: string

		// The name for the Data Flow transformation.
		name!: string
	})

	_#defs: "/$defs/sink/$defs/dataset": close({
		// The name for the Data Factory Dataset.
		name!: string

		// A map of parameters to associate with the Data Factory dataset.
		parameters?: [string]: string
	})

	_#defs: "/$defs/sink/$defs/flowlet": close({
		// The reference data flow parameters from dataset.
		dataset_parameters?: string

		// The name for the Data Factory Flowlet.
		name!: string

		// A map of parameters to associate with the Data Factory Flowlet.
		parameters?: [string]: string
	})

	_#defs: "/$defs/sink/$defs/linked_service": close({
		// The name for the Data Factory Linked Service.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	_#defs: "/$defs/sink/$defs/rejected_linked_service": close({
		// The name for the Data Factory Linked Service with schema.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	_#defs: "/$defs/sink/$defs/schema_linked_service": close({
		// The name for the Data Factory Linked Service with schema.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	_#defs: "/$defs/source/$defs/dataset": close({
		// The name for the Data Factory Dataset.
		name!: string

		// A map of parameters to associate with the Data Factory dataset.
		parameters?: [string]: string
	})

	_#defs: "/$defs/source/$defs/flowlet": close({
		// The reference data flow parameters from dataset.
		dataset_parameters?: string

		// The name for the Data Factory Flowlet.
		name!: string

		// A map of parameters to associate with the Data Factory Flowlet.
		parameters?: [string]: string
	})

	_#defs: "/$defs/source/$defs/linked_service": close({
		// The name for the Data Factory Linked Service.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	_#defs: "/$defs/source/$defs/rejected_linked_service": close({
		// The name for the Data Factory Linked Service with schema.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	_#defs: "/$defs/source/$defs/schema_linked_service": close({
		// The name for the Data Factory Linked Service with schema.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	_#defs: "/$defs/transformation/$defs/dataset": close({
		// The name for the Data Factory Dataset.
		name!: string

		// A map of parameters to associate with the Data Factory dataset.
		parameters?: [string]: string
	})

	_#defs: "/$defs/transformation/$defs/flowlet": close({
		// The reference data flow parameters from dataset.
		dataset_parameters?: string

		// The name for the Data Factory Flowlet.
		name!: string

		// A map of parameters to associate with the Data Factory Flowlet.
		parameters?: [string]: string
	})

	_#defs: "/$defs/transformation/$defs/linked_service": close({
		// The name for the Data Factory Linked Service.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})
}
