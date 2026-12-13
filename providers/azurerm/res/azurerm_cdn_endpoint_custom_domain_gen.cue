package res

import "list"

azurerm_cdn_endpoint_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_endpoint_custom_domain")
	close({
		cdn_managed_https?:  matchN(1, [#cdn_managed_https, list.MaxItems(1) & [...#cdn_managed_https]])
		timeouts?:           #timeouts
		user_managed_https?: matchN(1, [#user_managed_https, list.MaxItems(1) & [...#user_managed_https]])

		// The ID of the CDN Endpoint.
		cdn_endpoint_id!: string

		// The host name of the custom domain.
		host_name!: string
		id?:        string

		// The name which should be used for this CDN Endpoint Custom Domain.
		name!: string
	})

	#cdn_managed_https: close({
		// The type of HTTPS certificate.
		certificate_type!: string

		// The type of protocol.
		protocol_type!: string

		// The minimum TLS protocol version that is used for HTTPS.
		tls_version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#user_managed_https: close({
		// The ID of the Key Vault Secret that contains the HTTPS certificate.
		key_vault_secret_id!: string

		// The minimum TLS protocol version that is used for HTTPS.
		tls_version?: string
	})
}
