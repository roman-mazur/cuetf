package data

azurerm_iothub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_iothub")
	close({
		timeouts?: #timeouts

		// The Hostname of the IoTHub.
		hostname?: string
		id?:       string

		// The name of this IoTHub.
		name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
