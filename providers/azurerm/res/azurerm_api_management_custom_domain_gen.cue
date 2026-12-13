package res

azurerm_api_management_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_custom_domain")
	close({
		developer_portal?: matchN(1, [#developer_portal, [...#developer_portal]])
		gateway?:          matchN(1, [#gateway, [...#gateway]])
		management?:       matchN(1, [#management, [...#management]])
		portal?:           matchN(1, [#portal, [...#portal]])
		scm?:              matchN(1, [#scm, [...#scm]])
		timeouts?:         #timeouts

		// The ID of the API Management service for which to configure Custom Domains.
		api_management_id!: string
		id?:                string
	})

	#developer_portal: close({
		// The Base64-encoded certificate.
		certificate?: string

		// The password associated with the certificate provided above.
		certificate_password?: string

		// The source of the certificate.
		certificate_source?: string

		// The status of the certificate.
		certificate_status?: string
		expiry?:             string

		// The host name to use.
		host_name!: string

		// The ID of the Key Vault Secret containing the SSL Certificate, which must be
		// of the type `application/x-pkcs12`.
		key_vault_certificate_id?: string

		// Whether Client Certificate Negotiation should be enabled for this Hostname.
		negotiate_client_certificate?: bool

		// The Managed Service Identity Client ID, which has `GET` access to the Key
		// Vault containing the SSL certificate.
		ssl_keyvault_identity_client_id?: string
		subject?:                         string
		thumbprint?:                      string
	})

	#gateway: close({
		// The Base64-encoded certificate.
		certificate?: string

		// The password associated with the certificate provided above.
		certificate_password?: string

		// The source of the certificate.
		certificate_source?: string

		// The status of the certificate.
		certificate_status?:  string
		default_ssl_binding?: bool
		expiry?:              string

		// The host name to use.
		host_name!: string

		// The ID of the Key Vault Secret containing the SSL Certificate, which must be
		// of the type `application/x-pkcs12`.
		key_vault_certificate_id?: string

		// Whether Client Certificate Negotiation should be enabled for this Hostname.
		negotiate_client_certificate?: bool

		// The Managed Service Identity Client ID, which has `GET` access to the Key
		// Vault containing the SSL certificate.
		ssl_keyvault_identity_client_id?: string
		subject?:                         string
		thumbprint?:                      string
	})

	#management: close({
		// The Base64-encoded certificate.
		certificate?: string

		// The password associated with the certificate provided above.
		certificate_password?: string

		// The source of the certificate.
		certificate_source?: string

		// The status of the certificate.
		certificate_status?: string
		expiry?:             string

		// The host name to use.
		host_name!: string

		// The ID of the Key Vault Secret containing the SSL Certificate, which must be
		// of the type `application/x-pkcs12`.
		key_vault_certificate_id?: string

		// Whether Client Certificate Negotiation should be enabled for this Hostname.
		negotiate_client_certificate?: bool

		// The Managed Service Identity Client ID, which has `GET` access to the Key
		// Vault containing the SSL certificate.
		ssl_keyvault_identity_client_id?: string
		subject?:                         string
		thumbprint?:                      string
	})

	#portal: close({
		// The Base64-encoded certificate.
		certificate?: string

		// The password associated with the certificate provided above.
		certificate_password?: string

		// The source of the certificate.
		certificate_source?: string

		// The status of the certificate.
		certificate_status?: string
		expiry?:             string

		// The host name to use.
		host_name!: string

		// The ID of the Key Vault Secret containing the SSL Certificate, which must be
		// of the type `application/x-pkcs12`.
		key_vault_certificate_id?: string

		// Whether Client Certificate Negotiation should be enabled for this Hostname.
		negotiate_client_certificate?: bool

		// The Managed Service Identity Client ID, which has `GET` access to the Key
		// Vault containing the SSL certificate.
		ssl_keyvault_identity_client_id?: string
		subject?:                         string
		thumbprint?:                      string
	})

	#scm: close({
		// The Base64-encoded certificate.
		certificate?: string

		// The password associated with the certificate provided above.
		certificate_password?: string

		// The source of the certificate.
		certificate_source?: string

		// The status of the certificate.
		certificate_status?: string
		expiry?:             string

		// The host name to use.
		host_name!: string

		// The ID of the Key Vault Secret containing the SSL Certificate, which must be
		// of the type `application/x-pkcs12`.
		key_vault_certificate_id?: string

		// Whether Client Certificate Negotiation should be enabled for this Hostname.
		negotiate_client_certificate?: bool

		// The Managed Service Identity Client ID, which has `GET` access to the Key
		// Vault containing the SSL certificate.
		ssl_keyvault_identity_client_id?: string
		subject?:                         string
		thumbprint?:                      string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
