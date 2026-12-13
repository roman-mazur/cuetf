package res

azurerm_network_function_azure_traffic_collector: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_function_azure_traffic_collector")
	close({
		timeouts?: #timeouts

		// The list of Resource IDs of collector policies.
		collector_policy_ids?: [...string]
		id?:                   string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Network Function Azure Traffic Collector.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Resource ID of Virtual Hub.
		virtual_hub_id?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
