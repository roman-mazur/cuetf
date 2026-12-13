package res

azurerm_key_vault_certificate_issuer: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_certificate_issuer")
	close({
		admin?:    matchN(1, [#admin, [...#admin]])
		timeouts?: #timeouts

		// The account number with the third-party Certificate Issuer.
		account_id?: string
		id?:         string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The name which should be used for this Key Vault Certificate Issuer.
		name!: string

		// The ID of the organization as provided to the issuer.
		org_id?: string

		// The password associated with the account and organization ID at the
		// third-party Certificate Issuer. If not specified, will not overwrite any
		// previous value.
		password?: string

		// The name of the third-party Certificate Issuer.
		provider_name!: string
	})

	#admin: close({
		// E-mail address of the admin.
		email_address!: string

		// First name of the admin.
		first_name?: string

		// Last name of the admin.
		last_name?: string

		// Phone number of the admin.
		phone?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
