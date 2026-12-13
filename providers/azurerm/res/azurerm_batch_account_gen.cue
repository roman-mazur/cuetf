package res

import "list"

azurerm_batch_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_batch_account")
	close({
		identity?:            matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		key_vault_reference?: matchN(1, [#key_vault_reference, list.MaxItems(1) & [...#key_vault_reference]])
		network_profile?:     matchN(1, [#network_profile, list.MaxItems(1) & [...#network_profile]])
		timeouts?:            #timeouts

		// The account endpoint used to interact with the Batch service.
		account_endpoint?: string

		// The allowed authentication mode for the Batch Account.
		allowed_authentication_modes?: [...string]

		// Whether customer managed key encryption should be used to encrypt Batch Account data.
		encryption?: [...close({key_vault_key_id?: string})]
		id?:         string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Batch Account. Only lowercase Alphanumeric characters allowed.
		name!: string

		// The mode to use for pool allocation.
		pool_allocation_mode?: string

		// The Batch Account primary access key.
		primary_access_key?: string

		// Whether public network access is allowed for this server.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Batch Account secondary access key.
		secondary_access_key?: string

		// The Storage Account authentication mode.
		storage_account_authentication_mode?: string

		// The Storage Account to use for the Batch Account. If not specified, Azure
		// Batch will manage the storage.
		storage_account_id?: string

		// The User Assigned Identity for the Storage Account.
		storage_account_node_identity?: string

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

	#key_vault_reference: close({
		// The Azure identifier of the Azure KeyVault to use.
		id!: string

		// The HTTPS URL of the Azure KeyVault to use.
		url!: string
	})

	#network_profile: close({
		account_access?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/account_access",
			list.MaxItems(1) & [..._#defs."/$defs/network_profile/$defs/account_access"],
		])
		node_management_access?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/node_management_access",
			list.MaxItems(1) & [..._#defs."/$defs/network_profile/$defs/node_management_access"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/network_profile/$defs/account_access": close({
		ip_rule?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/account_access/$defs/ip_rule",
			[..._#defs."/$defs/network_profile/$defs/account_access/$defs/ip_rule"],
		])

		// The default action.
		default_action?: string
	})

	_#defs: "/$defs/network_profile/$defs/account_access/$defs/ip_rule": close({
		// The action of the IP rule.
		action?: string

		// The CIDR block from which requests will match the rule.
		ip_range!: string
	})

	_#defs: "/$defs/network_profile/$defs/node_management_access": close({
		ip_rule?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/node_management_access/$defs/ip_rule",
			[..._#defs."/$defs/network_profile/$defs/node_management_access/$defs/ip_rule"],
		])

		// The default action.
		default_action?: string
	})

	_#defs: "/$defs/network_profile/$defs/node_management_access/$defs/ip_rule": close({
		// The action of the IP rule.
		action?: string

		// The CIDR block from which requests will match the rule.
		ip_range!: string
	})
}
