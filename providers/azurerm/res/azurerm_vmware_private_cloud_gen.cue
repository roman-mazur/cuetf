package res

import "list"

azurerm_vmware_private_cloud: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vmware_private_cloud")
	close({
		management_cluster!: matchN(1, [
			#management_cluster,
			list.MaxItems(1) & list.MinItems(1) & [...#management_cluster],
		])
		timeouts?: #timeouts
		circuit?: [...close({
			express_route_id?:                 string
			express_route_private_peering_id?: string
			primary_subnet_cidr?:              string
			secondary_subnet_cidr?:            string
		})]

		// The endpoint for the VMware HCX Cloud Manager.
		hcx_cloud_manager_endpoint?: string

		// Whether the Azure VMware Solution Private Cloud should be connected to the
		// internet. This field can not be updated with `management_cluster[0].size`
		// together.
		internet_connection_enabled?: bool
		id?:                          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The network used to access VMware vCenter Server and NSX Manager.
		management_subnet_cidr?: string

		// The name which should be used for this Azure VMware Solution Private Cloud.
		name!: string

		// The subnet which should be unique across Virtual Network in your subscription
		// as well as on-premises.
		network_subnet_cidr!: string

		// The thumbprint of the VMware NSX Manager SSL certificate.
		nsxt_certificate_thumbprint?: string

		// The endpoint for the VMware NSX Manager.
		nsxt_manager_endpoint?: string

		// The password of the VMware NSX Manager cloudadmin.
		nsxt_password?: string

		// The network which is used for Virtual Machine cold migration, cloning, and snapshot migration.
		provisioning_subnet_cidr?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Name of the SKU used for this Azure VMware Solution Private Cloud.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The thumbprint of the VMware vCenter Server SSL certificate.
		vcenter_certificate_thumbprint?: string

		// The password of the VMware vCenter Server cloudadmin.
		vcenter_password?: string

		// The endpoint for VMware vCenter Server Appliance.
		vcsa_endpoint?: string

		// The network which is used for live migration of Virtual Machines.
		vmotion_subnet_cidr?: string
	})

	#management_cluster: close({
		// A list of hosts in the management cluster.
		hosts?: [...string]

		// The ID of the management cluster.
		id?: number

		// The size of the management cluster. This field can not be updated with
		// `internet_connection_enabled` together.
		size!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
