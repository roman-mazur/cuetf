package data

azurerm_arc_resource_bridge_appliance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_arc_resource_bridge_appliance")
	close({
		timeouts?: #timeouts

		// Fabric/Infrastructure for this Arc Resource Bridge Appliance.
		distro?: string
		id?:     string

		// The infrastructure provider about the connected Arc Resource Bridge Appliance.
		infrastructure_provider?: string
		identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Arc Resource Bridge Appliance.
		name!: string

		// RSA public key in PKCS1 format encoded in base64.
		public_key_base64?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
