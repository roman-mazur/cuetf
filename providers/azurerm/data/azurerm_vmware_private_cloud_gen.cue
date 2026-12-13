package data

azurerm_vmware_private_cloud: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_vmware_private_cloud")
	close({
		timeouts?: #timeouts
		circuit?: [...close({
			express_route_id?:                 string
			express_route_private_peering_id?: string
			primary_subnet_cidr?:              string
			secondary_subnet_cidr?:            string
		})]

		// The endpoint for the VMware HCX Cloud Manager.
		hcx_cloud_manager_endpoint?: string

		// Whether the Azure VMware Solution Private Cloud is connected to the internet.
		internet_connection_enabled?: bool
		id?:                          string

		// The Azure Region in which the resource exists.
		location?: string

		// The network used to access VMware vCenter Server and NSX Manager.
		management_subnet_cidr?: string

		// The name of this Azure VMware Solution Private Cloud.
		name!: string
		management_cluster?: [...close({
			hosts?: [...string]
			id?:    number
			size?:  number
		})]

		// The subnet CIDR of the Azure VMware Solution Private Cloud.
		network_subnet_cidr?: string

		// The thumbprint of the VMware NSX Manager SSL certificate.
		nsxt_certificate_thumbprint?: string

		// The endpoint for the VMware NSX Manager.
		nsxt_manager_endpoint?: string

		// The network which is used for Virtual Machine cold migration, cloning, and snapshot migration.
		provisioning_subnet_cidr?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Name of the SKU used for this Azure VMware Solution Private Cloud.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The thumbprint of the VMware vCenter Server SSL certificate.
		vcenter_certificate_thumbprint?: string

		// The endpoint for VMware vCenter Server Appliance.
		vcsa_endpoint?: string

		// The network which is used for live migration of Virtual Machines.
		vmotion_subnet_cidr?: string
	})

	#timeouts: close({read?: string})
}
