package res

import "list"

azurerm_mssql_job_agent: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_job_agent")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The ID of the database to store metadata for this Elastic Job Agent.
		database_id!: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Elastic Job Agent.
		name!: string

		// The name of the SKU to use for this Elastic Job Agent.
		sku?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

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
