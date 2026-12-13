package res

import "list"

azurerm_cognitive_account_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_account_project")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The ID of the Cognitive Account.
		cognitive_account_id!: string

		// Whether this project is the default project for the Cognitive Account.
		default?: bool

		// A description of the Cognitive Account Project.
		description?: string

		// The display name of the Cognitive Account Project.
		display_name?: string

		// A mapping of endpoint names to endpoint URLs for the project.
		endpoints?: [string]: string
		id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Cognitive Account Project.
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
}
