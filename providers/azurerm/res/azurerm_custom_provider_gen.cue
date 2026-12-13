package res

azurerm_custom_provider: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_custom_provider")
	close({
		action?:        matchN(1, [#action, [...#action]])
		resource_type?: matchN(1, [#resource_type, [...#resource_type]])
		timeouts?:      #timeouts
		validation?:    matchN(1, [#validation, [...#validation]])
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Custom Provider.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#action: close({
		// The endpoint of the action.
		endpoint!: string

		// The name of the action.
		name!: string
	})

	#resource_type: close({
		// The endpoint of the route definition.
		endpoint!: string

		// The name of the route definition.
		name!: string

		// The routing type that is supported for the resource request.
		routing_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#validation: close({
		// The endpoint where the validation specification is located.
		specification!: string
	})
}
