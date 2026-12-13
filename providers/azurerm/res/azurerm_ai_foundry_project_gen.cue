package res

import "list"

azurerm_ai_foundry_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_ai_foundry_project")
	close({
		identity?:           matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:           #timeouts
		ai_services_hub_id!: string

		// The Azure Region in which to provision the resource.
		location!:    string
		description?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		friendly_name?:                  string
		high_business_impact_enabled?:   bool
		id?:                             string
		name!:                           string
		primary_user_assigned_identity?: string
		project_id?:                     string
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
