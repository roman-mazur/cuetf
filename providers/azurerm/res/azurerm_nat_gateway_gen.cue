package res

azurerm_nat_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_nat_gateway")
	close({
		timeouts?: #timeouts
		id?:       string

		// The idle timeout which should be used in minutes.
		idle_timeout_in_minutes?: number

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the NAT Gateway.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The resource GUID property of the NAT Gateway.
		resource_guid?: string

		// The SKU which should be used.
		sku_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A list of Availability Zones in which this NAT Gateway should be located.
		zones?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
