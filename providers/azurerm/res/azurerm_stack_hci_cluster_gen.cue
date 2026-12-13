package res

import "list"

azurerm_stack_hci_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stack_hci_cluster")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The ID of the Automanage Configuration assigned to the Azure Stack HCI Cluster.
		automanage_configuration_id?: string

		// The Client ID of the Azure Active Directory Application which is used by the
		// Azure Stack HCI Cluster.
		client_id?: string

		// An immutable UUID for the Azure Stack HCI Cluster.
		cloud_id?: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Azure Stack HCI Cluster.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The object ID of the Resource Provider Service Principal.
		resource_provider_object_id?: string

		// The region specific Data Path Endpoint of the Azure Stack HCI Cluster.
		service_endpoint?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Tenant ID of the Azure Active Directory which is used by the Azure Stack HCI Cluster.
		tenant_id?: string
	})

	#identity: close({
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
