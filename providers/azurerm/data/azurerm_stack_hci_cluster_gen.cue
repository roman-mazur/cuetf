package data

azurerm_stack_hci_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_stack_hci_cluster")
	close({
		timeouts?: #timeouts

		// The ID of the Automanage Configuration assigned to the Azure Stack HCI Cluster.
		automanage_configuration_id?: string

		// The Client ID of the Azure Active Directory used by the Azure Stack HCI Cluster.
		client_id?: string

		// An immutable UUID for the Azure Stack HCI Cluster.
		cloud_id?: string
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the Azure Stack HCI Cluster.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The object ID of the Resource Provider Service Principal.
		resource_provider_object_id?: string

		// The region specific Data Path Endpoint of the Azure Stack HCI Cluster.
		service_endpoint?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Tenant ID of the Azure Active Directory used by the Azure Stack HCI Cluster.
		tenant_id?: string
	})

	#timeouts: close({read?: string})
}
