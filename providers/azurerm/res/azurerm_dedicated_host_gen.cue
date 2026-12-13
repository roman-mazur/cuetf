package res

azurerm_dedicated_host: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dedicated_host")
	close({
		timeouts?: #timeouts

		// Whether the Dedicated Host should automatically be replaced in case of a Hardware Failure.
		auto_replace_on_failure?: bool

		// The ID of the Dedicated Host Group where the Dedicated Host should exist.
		dedicated_host_group_id!: string
		id?:                      string

		// The software license type that will be applied to the VMs deployed on the Dedicated Host.
		license_type?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Dedicated Host.
		name!: string

		// The fault domain of the Dedicated Host Group in which to create the Dedicated Host.
		platform_fault_domain!: number

		// The SKU name of the Dedicated Host.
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
