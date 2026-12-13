package res

import "list"

azurerm_managed_application: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_managed_application")
	close({
		identity?:                  matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		plan?:                      matchN(1, [#plan, list.MaxItems(1) & [...#plan]])
		timeouts?:                  #timeouts
		application_definition_id?: string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name of the resource group in which to create the resource.
		managed_resource_group_name!: string
		kind!:                        string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		name!: string
		outputs?: [string]: string
		parameter_values?: string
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

	#plan: close({
		name!:           string
		product!:        string
		promotion_code?: string
		publisher!:      string
		version!:        string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
