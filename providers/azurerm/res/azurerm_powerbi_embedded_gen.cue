package res

azurerm_powerbi_embedded: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_powerbi_embedded")
	close({
		timeouts?: #timeouts

		// A set of administrator user identities, which manages the Power BI Embedded
		// and must be a member user or a Service Principal in your AAD tenant.
		administrators!: [...string]
		id?:             string

		// The Azure Region in which to provision the resource.
		location!: string

		// Sets the PowerBI Embedded's mode.
		mode?: string

		// The name of the PowerBI Embedded.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Sets the PowerBI Embedded's pricing level's SKU.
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
