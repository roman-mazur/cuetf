package data

azurerm_dev_center_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dev_center_project")
	close({
		timeouts?: #timeouts

		// The description of the Dev Center Project.
		description?: string

		// The ID of the associated Dev Center.
		dev_center_id?: string

		// The URI of the Dev Center.
		dev_center_uri?: string
		id?:             string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The maximum number of Dev Boxes a single user can create across all pools in the project.
		maximum_dev_boxes_per_user?: number

		// The name of this Dev Center Project.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
