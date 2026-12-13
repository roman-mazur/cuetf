package res

import "list"

azurerm_dev_center_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_project")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// Description of the project.
		description?: string

		// Resource ID of an associated DevCenter.
		dev_center_id!: string

		// The URI of the Dev Center resource this project is associated with.
		dev_center_uri?: string
		id?:             string

		// The Azure Region in which to provision the resource.
		location!: string

		// When specified, limits the maximum number of Dev Boxes a single user can
		// create across all pools in the project.
		maximum_dev_boxes_per_user?: number

		// The name of this Dev Center Project.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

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
}
