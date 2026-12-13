package res

import "list"

azurerm_fabric_capacity: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_fabric_capacity")
	close({
		sku!:      matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?: #timeouts

		// An array of administrator user identities. The member must be an Entra user
		// or a Service Principal.
		administration_members?: [...string]
		id?:                     string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for the Fabric Capacity.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#sku: close({
		// The name of the SKU to use for the Fabric Capacity.
		name!: string

		// The tier of the SKU to use for the Fabric Capacity.
		tier!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
