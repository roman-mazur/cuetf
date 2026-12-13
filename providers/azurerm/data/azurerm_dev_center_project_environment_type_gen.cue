package data

azurerm_dev_center_project_environment_type: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dev_center_project_environment_type")
	close({
		timeouts?: #timeouts

		// A list of roles assigned to the environment creator.
		creator_role_assignment_roles?: [...string]

		// The ID of the subscription that the Environment Type is mapped to.
		deployment_target_id?: string

		// The ID of the Dev Center Project.
		dev_center_project_id!: string
		id?:                    string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of this Dev Center Project Environment Type.
		name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		user_role_assignment?: [...close({
			roles?:   [...string]
			user_id?: string
		})]
	})

	#timeouts: close({read?: string})
}
