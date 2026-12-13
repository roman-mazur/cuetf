package res

import "list"

azurerm_healthcare_medtech_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_healthcare_medtech_service")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The Device Mappings of the Med Tech Service.
		device_mapping_json!: string

		// The Consumer Group of the Event Hub to connect to.
		eventhub_consumer_group_name!: string

		// The name of the Event Hub to connect to.
		eventhub_name!: string

		// The namespace name of the Event Hub to connect to.
		eventhub_namespace_name!: string
		id?:                      string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Healthcare Med Tech Service.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Healthcare Workspace where the Healthcare Med Tech Service should exist.
		workspace_id!: string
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
