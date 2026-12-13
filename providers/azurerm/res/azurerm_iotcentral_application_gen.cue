package res

import "list"

azurerm_iotcentral_application: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iotcentral_application")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// A `display_name` name. Custom display name for the IoT Central application.
		display_name?: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the IotHub resource.
		name!: string

		// Whether public network access is allowed for the IoT Central Application.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A `sku` name.
		sku?: string

		// A `sub_domain` name. Subdomain for the IoT Central URL. Each application must
		// have a unique subdomain.
		sub_domain!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A `template` name. IoT Central application template name.
		template?: string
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
