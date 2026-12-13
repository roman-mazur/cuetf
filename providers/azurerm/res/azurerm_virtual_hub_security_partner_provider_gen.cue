package res

azurerm_virtual_hub_security_partner_provider: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_hub_security_partner_provider")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Security Partner Provider.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The security provider name.
		security_provider_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Hub within which this Security Partner Provider should be created.
		virtual_hub_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
