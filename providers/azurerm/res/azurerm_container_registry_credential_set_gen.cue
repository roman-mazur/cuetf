package res

import "list"

azurerm_container_registry_credential_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry_credential_set")
	close({
		authentication_credentials!: matchN(1, [
			#authentication_credentials,
			list.MaxItems(1) & list.MinItems(1) & [...#authentication_credentials],
		])
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The ID of the Container Registry.
		container_registry_id!: string
		id?:                    string

		// The login server for the Credential Set.
		login_server!: string

		// The name which should be used for this Container Registry Credential Set.
		name!: string
	})

	#authentication_credentials: close({
		// The URI of the secret containing the password in a Key Vault.
		password_secret_id!: string

		// The URI of the secret containing the username in a Key Vault.
		username_secret_id!: string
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
