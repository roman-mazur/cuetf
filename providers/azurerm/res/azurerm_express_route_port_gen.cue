package res

import "list"

azurerm_express_route_port: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_express_route_port")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		link1?:    matchN(1, [#link1, list.MaxItems(1) & [...#link1]])
		link2?:    matchN(1, [#link2, list.MaxItems(1) & [...#link2]])
		timeouts?: #timeouts

		// Bandwidth of the Express Route Port in Gbps.
		bandwidth_in_gbps!: number

		// The billing type of the Express Route Port.
		billing_type?: string

		// The encapsulation method used for the Express Route Port.
		encapsulation!: string

		// The EtherType of the Express Route Port.
		ethertype?: string

		// The resource GUID of the Express Route Port.
		guid?: string
		id?:   string

		// The Azure Region in which to provision the resource.
		location!: string

		// The maximum transmission unit of the Express Route Port.
		mtu?: string

		// The name which should be used for this Express Route Port.
		name!: string

		// The name of the peering location that this Express Route Port is physically mapped to.
		peering_location!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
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

	#link1: close({
		admin_enabled?:                 bool
		connector_type?:                string
		id?:                            string
		interface_name?:                string
		macsec_cak_keyvault_secret_id?: string
		macsec_cipher?:                 string
		macsec_ckn_keyvault_secret_id?: string
		macsec_sci_enabled?:            bool
		patch_panel_id?:                string
		rack_id?:                       string
		router_name?:                   string
	})

	#link2: close({
		admin_enabled?:                 bool
		connector_type?:                string
		id?:                            string
		interface_name?:                string
		macsec_cak_keyvault_secret_id?: string
		macsec_cipher?:                 string
		macsec_ckn_keyvault_secret_id?: string
		macsec_sci_enabled?:            bool
		patch_panel_id?:                string
		rack_id?:                       string
		router_name?:                   string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
