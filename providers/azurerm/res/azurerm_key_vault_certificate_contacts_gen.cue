package res

import "list"

azurerm_key_vault_certificate_contacts: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_certificate_contacts")
	close({
		contact!:  matchN(1, [#contact, list.MinItems(1) & [...#contact]])
		timeouts?: #timeouts
		id?:       string

		// The ID of the Key Vault.
		key_vault_id!: string
	})

	#contact: close({
		// E-mail address of the contact.
		email!: string

		// Name of the contact.
		name?: string

		// Phone number of the contact.
		phone?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
