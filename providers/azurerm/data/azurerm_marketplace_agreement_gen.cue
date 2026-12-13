package data

azurerm_marketplace_agreement: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_marketplace_agreement")
	close({
		timeouts?: #timeouts

		// Whether the Marketplace Agreement has been accepted.
		accepted?: bool
		id?:       string

		// The Offer of the Marketplace Image.
		offer!:             string
		license_text_link?: string

		// The Plan of the Marketplace Image.
		plan!: string

		// The Publisher of the Marketplace Image.
		publisher!:           string
		privacy_policy_link?: string
	})

	#timeouts: close({read?: string})
}
