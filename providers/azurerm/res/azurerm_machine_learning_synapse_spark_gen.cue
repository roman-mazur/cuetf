package res

import "list"

azurerm_machine_learning_synapse_spark: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_machine_learning_synapse_spark")
	close({
		identity?:    matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:    #timeouts
		description?: string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		local_auth_enabled?:            bool
		machine_learning_workspace_id!: string
		name!:                          string
		synapse_spark_pool_id!:         string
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
	})
}
