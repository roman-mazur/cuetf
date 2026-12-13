package res

import "list"

azurerm_application_insights_workbook: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_insights_workbook")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// Workbook category, as defined by the user at creation time. There may be
		// additional category types beyond the following: `workbook`, `sentinel`.
		category?: string

		// Configuration of this particular workbook. Configuration data is a string containing valid JSON.
		data_json!: string

		// The description of the workbook.
		description?: string

		// The user-defined name (display name) of the workbook.
		display_name!: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Workbook as a UUID/GUID. It should not contain any uppercase letters.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Resource ID for a source resource. It should not contain any uppercase letters.
		source_id?: string

		// The Resource Manager ID of the Storage Container when bring your own storage is used.
		storage_container_id?: string

		// A mapping of tags which should be assigned to the Workbook.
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
