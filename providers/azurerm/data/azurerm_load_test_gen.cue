package data

azurerm_load_test: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_load_test")
	close({
		timeouts?: #timeouts

		// Resource data plane URI.
		data_plane_uri?: string

		// Description of the resource.
		description?: string
		encryption?: [...close({
			identity?: [...close({
				identity_id?: string
				type?:        string
			})]
			key_url?: string
		})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Load Test Service.
		name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
