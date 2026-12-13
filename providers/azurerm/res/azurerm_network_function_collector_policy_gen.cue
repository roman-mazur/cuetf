package res

import "list"

azurerm_network_function_collector_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_function_collector_policy")
	close({
		ipfx_emission!:  matchN(1, [#ipfx_emission, list.MaxItems(1) & list.MinItems(1) & [...#ipfx_emission]])
		ipfx_ingestion!: matchN(1, [#ipfx_ingestion, list.MaxItems(1) & list.MinItems(1) & [...#ipfx_ingestion]])
		timeouts?:       #timeouts
		id?:             string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Network Function Collector Policy.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Azure Traffic Collector ID of the Network Function Collector Policy.
		traffic_collector_id!: string
	})

	#ipfx_emission: close({
		// A list of emission destination types.
		destination_types!: [...string]
	})

	#ipfx_ingestion: close({
		// A list of ingestion source resource IDs.
		source_resource_ids!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
