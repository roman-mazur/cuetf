package res

import "list"

azurerm_elastic_san_volume_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_elastic_san_volume_group")
	close({
		encryption?:   matchN(1, [#encryption, list.MaxItems(1) & [...#encryption]])
		identity?:     matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		network_rule?: matchN(1, [#network_rule, [...#network_rule]])
		timeouts?:     #timeouts

		// The ID of the Elastic SAN.
		elastic_san_id!: string

		// The type of the key used to encrypt the data of the disk.
		encryption_type?: string
		id?:              string

		// The name of this Elastic SAN Volume Group.
		name!: string

		// The type of the storage target.
		protocol_type?: string
	})

	#encryption: close({
		// The timestamp of the expiration time for the current version of the customer managed key.
		current_versioned_key_expiration_timestamp?: string

		// The ID of the current versioned Key Vault Key in use.
		current_versioned_key_id?: string

		// The Key Vault Key URI for Customer Managed Key encryption, which can be
		// either a full URI or a versionless URI.
		key_vault_key_id!: string

		// The timestamp of the last rotation of the Key Vault Key.
		last_key_rotation_timestamp?: string

		// The ID of the User Assigned Identity used by this Elastic SAN Volume Group.
		user_assigned_identity_id?: string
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

	#network_rule: close({
		// The action to take when the Subnet attempts to access this Elastic SAN Volume Group.
		action?: string

		// The ID of the Subnet which should be allowed to access this Elastic SAN Volume Group.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
