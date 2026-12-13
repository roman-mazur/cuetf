package res

import "list"

azurerm_arc_resource_bridge_appliance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_arc_resource_bridge_appliance")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// A supported Fabric/Infrastructure for this Arc Resource Bridge Appliance.
		distro!: string
		id?:     string

		// The infrastructure provider about the connected Arc Resource Bridge Appliance.
		infrastructure_provider!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The Name which should be used for this Arc Resource Bridge Appliance.
		name!: string

		// The `public_key_base64` is an RSA public key in PKCS1 format encoded in base64.
		public_key_base64?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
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
