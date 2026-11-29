package res

import "list"

azurerm_cdn_frontdoor_secret: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_secret")
	close({
		secret!:                     matchN(1, [#secret, list.MaxItems(1) & list.MinItems(1) & [...#secret]])
		timeouts?:                   #timeouts
		cdn_frontdoor_profile_id!:   string
		cdn_frontdoor_profile_name?: string
		id?:                         string
		name!:                       string
	})

	#secret: close({
		customer_certificate!: matchN(1, [
			_#defs."/$defs/secret/$defs/customer_certificate",
			list.MinItems(1) & [..._#defs."/$defs/secret/$defs/customer_certificate"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})

	_#defs: "/$defs/secret/$defs/customer_certificate": close({
		expiration_date?:           string
		key_vault_certificate_id!:  string
		subject_alternative_names?: [...string]
	})
}
