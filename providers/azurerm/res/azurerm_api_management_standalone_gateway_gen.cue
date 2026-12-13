package res

import "list"

azurerm_api_management_standalone_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_standalone_gateway")
	close({
		sku!:      matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?: #timeouts

		// The subnet ID in which the backend systems are hosted.
		backend_subnet_id?: string
		id?:                string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this API Management Standalone Gateway.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The type of VPN in which API Management gateway needs to be configured.
		virtual_network_type?: string
	})

	#sku: close({
		// The number of deployed units of the SKU.
		capacity?: number

		// The name of the SKU.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
