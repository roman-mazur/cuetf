package res

azurerm_iothub_fallback_route: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_fallback_route")
	close({
		timeouts?: #timeouts

		// The condition that is evaluated to apply the routing rule. For grammar, see:
		// <https://learn.microsoft.com/azure/iot-hub/iot-hub-devguide-query-language>.
		condition?: string

		// Used to specify whether the fallback route is enabled.
		enabled!: bool

		// The endpoints to which messages that satisfy the condition are routed.
		// Currently only 1 endpoint is allowed.
		endpoint_names!: [...string]
		id?:             string

		// The name of the IoTHub to which this Fallback Route belongs.
		iothub_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The source that the routing rule is to be applied to.
		source?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
