package res

import "list"

azurerm_dev_center_project_environment_type: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_project_environment_type")
	close({
		identity!:             matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?:             #timeouts
		user_role_assignment?: matchN(1, [#user_role_assignment, [...#user_role_assignment]])

		// A list of roles to assign to the environment creator.
		creator_role_assignment_roles?: [...string]

		// The ID of the subscription that the Environment Type will be mapped to. The
		// environment's resources will be deployed into this subscription.
		deployment_target_id!: string

		// The ID of the Dev Center Project.
		dev_center_project_id!: string
		id?:                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Dev Center Project Environment Type.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#user_role_assignment: close({
		// A list of roles to assign to the `user_id`.
		roles!: [...string]

		// The user object ID that is assigned roles.
		user_id!: string
	})
}
