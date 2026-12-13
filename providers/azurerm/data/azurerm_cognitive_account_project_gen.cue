package data

azurerm_cognitive_account_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cognitive_account_project")
	close({
		timeouts?: #timeouts

		// The name of the Cognitive Services Account in which the Project exists.
		cognitive_account_name!: string

		// Whether this is the default project for the Cognitive Services Account.
		default?: bool

		// The description of the Cognitive Services Account Project.
		description?: string

		// The display name of the Cognitive Services Account Project.
		display_name?: string

		// A mapping of endpoint names to endpoint URLs for the Cognitive Services Account Project.
		endpoints?: [string]: string
		id?: string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the Cognitive Services Account Project.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
