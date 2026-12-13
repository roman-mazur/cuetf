package res

import "list"

azurerm_workloads_sap_discovery_virtual_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_workloads_sap_discovery_virtual_instance")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The ID of the Virtual Machine of the Central Server.
		central_server_virtual_machine_id!: string

		// The environment type for the SAP Discovery Virtual Instance.
		environment!: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the managed Resource Group for the SAP Discovery Virtual Instance.
		managed_resource_group_name?: string

		// The network access type for managed resources.
		managed_resources_network_access_type?: string

		// The name of the custom Storage Account created by the service in the managed Resource Group.
		managed_storage_account_name?: string

		// The name of the SAP Discovery Virtual Instance.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SAP Product type for the SAP Discovery Virtual Instance.
		sap_product!: string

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
