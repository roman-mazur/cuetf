package res

import "list"

azurerm_managed_application: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_managed_application")
	close({
		identity?:                    matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		plan?:                        matchN(1, [#plan, list.MaxItems(1) & [...#plan]])
		timeouts?:                    #timeouts
		application_definition_id?:   string
		id?:                          string
		kind!:                        string
		location!:                    string
		managed_resource_group_name!: string
		name!:                        string
		outputs?: [string]: string
		parameter_values?:    string
		resource_group_name!: string
		tags?: [string]: string
	})

	#identity: close({
		identity_ids?: [...string]
		principal_id?: string
		tenant_id?:    string
		type!:         string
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
