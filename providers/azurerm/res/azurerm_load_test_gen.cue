package res

import "list"

azurerm_load_test: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_load_test")
	close({
		encryption?: matchN(1, [#encryption, list.MaxItems(1) & [...#encryption]])
		identity?:   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:   #timeouts

		// Resource data plane URI.
		data_plane_uri?: string

		// Description of the resource.
		description?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Load Test.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#encryption: close({
		identity!: matchN(1, [
			_#defs."/$defs/encryption/$defs/identity",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/encryption/$defs/identity"],
		])

		// The URI specifying the Key Vault and key to be used to encrypt data in this
		// resource. The URI should include the key version.
		key_url!: string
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

	_#defs: "/$defs/encryption/$defs/identity": close({
		identity_id!: string
		type!:        string
	})
}
