package res

import "list"

azurerm_cdn_frontdoor_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_custom_domain")
	close({
		timeouts?: #timeouts
		tls!:      matchN(1, [#tls, list.MaxItems(1) & list.MinItems(1) & [...#tls]])

		// The ID of the Front Door Profile.
		cdn_frontdoor_profile_id!: string

		// The ID of the Azure DNS Zone which should be used for this Front Door Custom Domain.
		dns_zone_id?: string

		// The date and time that the token expires.
		expiration_date?: string

		// The host name of the domain.
		host_name!: string
		id?:        string

		// The name which should be used for this Front Door Custom Domain.
		name!: string

		// Challenge used for DNS TXT record or file based validation.
		validation_token?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#tls: close({
		cipher_suite?: matchN(1, [
			_#defs."/$defs/tls/$defs/cipher_suite",
			list.MaxItems(1) & [..._#defs."/$defs/tls/$defs/cipher_suite"],
		])

		// Resource ID of the Front Door Secret.
		cdn_frontdoor_secret_id?: string

		// The source of the SSL certificate.
		certificate_type?: string

		// TLS protocol version that will be used for HTTPS.
		minimum_version?: string
	})

	_#defs: "/$defs/tls/$defs/cipher_suite": close({
		custom_ciphers?: matchN(1, [
			_#defs."/$defs/tls/$defs/cipher_suite/$defs/custom_ciphers",
			list.MaxItems(1) & [..._#defs."/$defs/tls/$defs/cipher_suite/$defs/custom_ciphers"],
		])

		// The cipher suite set type.
		type!: string
	})

	_#defs: "/$defs/tls/$defs/cipher_suite/$defs/custom_ciphers": close({
		// A set of TLS 1.2 cipher suites.
		tls12?: [...string]

		// A set of TLS 1.3 cipher suites.
		tls13?: [...string]
	})
}
