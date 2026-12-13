package res

import "list"

azurerm_maps_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_maps_account")
	close({
		cors?:       matchN(1, [#cors, list.MaxItems(1) & [...#cors]])
		data_store?: matchN(1, [#data_store, [...#data_store]])
		identity?:   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:   #timeouts
		id?:         string

		// Whether local authentication is enabled for this Azure Maps Account. When
		// `false`, all authentication to the Azure Maps data-plane REST API is
		// disabled, except Azure AD authentication.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Azure Maps Account.
		name!: string

		// The primary key used to authenticate and authorize access to the Maps REST APIs.
		primary_access_key?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary key used to authenticate and authorize access to the Maps REST APIs.
		secondary_access_key?: string

		// The SKU of the Azure Maps Account.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A unique identifier for the Maps Account.
		x_ms_client_id?: string
	})

	#cors: close({
		// A list of origins that should be allowed to make cross-origin calls.
		allowed_origins!: [...string]
	})

	#data_store: close({
		// The ID of the Storage Account.
		storage_account_id?: string

		// The name given to the linked Storage Account.
		unique_name!: string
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
}
