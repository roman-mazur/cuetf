package res

azurerm_databox_edge_device: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_databox_edge_device")
	close({
		timeouts?: #timeouts
		device_properties?: [...close({
			capacity?:              number
			configured_role_types?: [...string]
			culture?:               string
			hcs_version?:           string
			model?:                 string
			node_count?:            number
			serial_number?:         string
			software_version?:      string
			status?:                string
			time_zone?:             string
			type?:                  string
		})]

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name which should be used for this Databox Edge Device.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The `sku_name` is comprised of two segments separated by a hyphen (e.g.
		// `TEA_1Node_UPS_Heater-Standard`). The first segment of the `sku_name`
		// defines the `name` of the SKU. The second segment defines the `tier` of the
		// `sku_name`. For more information see the [product
		// documentation](https://learn.microsoft.com/azure/templates/microsoft.databoxedge/databoxedgedevices).
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
