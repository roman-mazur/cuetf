package res

azurerm_security_center_subscription_pricing: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_security_center_subscription_pricing")
	close({
		extension?: matchN(1, [#extension, [...#extension]])
		timeouts?:  #timeouts
		id?:        string

		// The resource type this setting affects.
		resource_type?: string

		// Resource type pricing subplan. Contact your MSFT representative for possible values.
		subplan?: string

		// The pricing tier to use.
		tier!: string
	})

	#extension: close({
		// Key/Value pairs that are required for some extensions.
		additional_extension_properties?: [string]: string

		// The name of extension.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
