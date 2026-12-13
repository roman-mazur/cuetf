package res

azurerm_lighthouse_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lighthouse_assignment")
	close({
		timeouts?: #timeouts
		id?:       string

		// A Fully qualified path of the lighthouse definition, such as
		// `/subscriptions/0afefe50-734e-4610-8c82-a144aff49dea/providers/Microsoft.ManagedServices/registrationDefinitions/26c128c2-fefa-4340-9bb1-8e081c90ada2`.
		lighthouse_definition_id!: string

		// A unique UUID/GUID which identifies this lighthouse assignment- one will be
		// generated if not specified.
		name?: string

		// The scope at which the Lighthouse Assignment applies to, such as
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333` or
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup`.
		scope!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
