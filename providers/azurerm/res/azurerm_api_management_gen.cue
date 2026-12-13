package res

import "list"

azurerm_api_management: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management")
	close({
		additional_location?:    matchN(1, [#additional_location, [...#additional_location]])
		certificate?:            matchN(1, [#certificate, list.MaxItems(10) & [...#certificate]])
		delegation?:             matchN(1, [#delegation, list.MaxItems(1) & [...#delegation]])
		hostname_configuration?: matchN(1, [#hostname_configuration, list.MaxItems(1) & [...#hostname_configuration]])
		identity?:               matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		protocols?:              matchN(1, [#protocols, list.MaxItems(1) & [...#protocols]])
		security?:               matchN(1, [#security, list.MaxItems(1) & [...#security]])
		sign_in?:                matchN(1, [#sign_in, list.MaxItems(1) & [...#sign_in]])
		sign_up?:                matchN(1, [#sign_up, list.MaxItems(1) & [...#sign_up]])
		tenant_access?:          matchN(1, [#tenant_access, list.MaxItems(1) & [...#tenant_access]])
		timeouts?:               #timeouts
		virtual_network_configuration?: matchN(1, [
			#virtual_network_configuration,
			list.MaxItems(1) & [...#virtual_network_configuration],
		])

		// Whether to enforce a client certificate to be presented on each request to
		// the gateway. This is only supported when SKU type is `Consumption`.
		client_certificate_enabled?: bool

		// The URL for the Developer Portal associated with this API Management service.
		developer_portal_url?: string

		// Whether to disable the gateway in the main region. This is only supported
		// when `additional_location` is set.
		gateway_disabled?: bool

		// The Region URL for the Gateway of the API Management Service.
		gateway_regional_url?: string

		// The URL of the Gateway for the API Management Service.
		gateway_url?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The URL for the Management API associated with this API Management service.
		management_api_url?: string

		// The version which the control plane API calls to API Management service are
		// limited with version equal to or newer than.
		min_api_version?: string

		// Email address from which the notification will be sent.
		notification_sender_email?: string
		name!:                      string

		// The URL for the Publisher Portal associated with this API Management service.
		portal_url?: string

		// The Private IP addresses of the API Management Service.
		private_ip_addresses?: [...string]

		// ID of a standard SKU IPv4 Public IP.
		public_ip_address_id?: string

		// The Public IP addresses of the API Management Service.
		public_ip_addresses?: [...string]

		// Whether public access to the service is allowed.
		public_network_access_enabled?: bool

		// The email of publisher/company.
		publisher_email!: string

		// The name of publisher/company.
		publisher_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The URL for the SCM (Source Code Management) Endpoint associated with this
		// API Management service.
		scm_url?: string

		// `sku_name` is a string consisting of two parts separated by an underscore
		// (\_). The first part is the `name`. The second part is the `capacity` (e.g.
		// the number of deployed units of the `sku`), which must be a positive
		// `integer` (e.g. `Developer_1`).
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The type of Virtual Network you want to use.
		virtual_network_type?: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#additional_location: close({
		virtual_network_configuration?: matchN(1, [
			_#defs."/$defs/additional_location/$defs/virtual_network_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/additional_location/$defs/virtual_network_configuration"],
		])

		// The number of compute units in this region.
		capacity?: number

		// Only valid for an API Management service deployed in multiple locations. This
		// can be used to disable the gateway in this additional location.
		gateway_disabled?: bool

		// The URL of the Regional Gateway for the API Management Service in the specified region.
		gateway_regional_url?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The Private IP addresses of the API Management Service. Available only when
		// the API Manager instance is using Virtual Network mode.
		private_ip_addresses?: [...string]

		// ID of a standard SKU IPv4 Public IP.
		public_ip_address_id?: string

		// Public Static Load Balanced IP addresses of the API Management service in the
		// additional location. Available only for Basic, Standard and Premium SKU.
		public_ip_addresses?: [...string]

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#certificate: close({
		// The password for the certificate.
		certificate_password?: string

		// The Base64 Encoded PFX or Base64 Encoded X.509 Certificate.
		encoded_certificate!: string

		// The expiration date of the certificate in RFC3339 format: `2000-01-02T03:04:05Z`.
		expiry?: string

		// The name of the Certificate Store where this certificate should be stored.
		store_name!: string

		// The subject of the certificate.
		subject?: string

		// The thumbprint of the certificate.
		thumbprint?: string
	})

	#delegation: close({
		// Whether subscription requests should be delegated to an external URL.
		subscriptions_enabled?: bool

		// The delegation URL.
		url?: string

		// Whether user registration requests should be delegated to an external URL.
		user_registration_enabled?: bool

		// A base64-encoded validation key to validate, that a request is coming from Azure API Management.
		validation_key?: string
	})

	#hostname_configuration: close({
		developer_portal?: matchN(1, [
			_#defs."/$defs/hostname_configuration/$defs/developer_portal",
			[..._#defs."/$defs/hostname_configuration/$defs/developer_portal"],
		])
		management?: matchN(1, [
			_#defs."/$defs/hostname_configuration/$defs/management",
			[..._#defs."/$defs/hostname_configuration/$defs/management"],
		])
		portal?: matchN(1, [
			_#defs."/$defs/hostname_configuration/$defs/portal",
			[..._#defs."/$defs/hostname_configuration/$defs/portal"],
		])
		proxy?: matchN(1, [
			_#defs."/$defs/hostname_configuration/$defs/proxy",
			[..._#defs."/$defs/hostname_configuration/$defs/proxy"],
		])
		scm?: matchN(1, [
			_#defs."/$defs/hostname_configuration/$defs/scm",
			[..._#defs."/$defs/hostname_configuration/$defs/scm"],
		])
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

	#protocols: close({
		// Whether HTTP/2 should be supported by the API Management Service.
		http2_enabled?: bool
	})

	#security: close({
		// Whether SSL 3.0 should be enabled on the backend of the gateway.
		backend_ssl30_enabled?: bool

		// Whether TLS 1.0 should be enabled on the backend of the gateway.
		backend_tls10_enabled?: bool

		// Whether TLS 1.1 should be enabled on the backend of the gateway.
		backend_tls11_enabled?: bool

		// Whether SSL 3.0 should be enabled on the frontend of the gateway.
		frontend_ssl30_enabled?: bool

		// Whether TLS 1.0 should be enabled on the frontend of the gateway.
		frontend_tls10_enabled?: bool

		// Whether TLS 1.1 should be enabled on the frontend of the gateway.
		frontend_tls11_enabled?: bool

		// Whether the `TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA` cipher should be enabled.
		tls_ecdhe_ecdsa_with_aes128_cbc_sha_ciphers_enabled?: bool

		// Whether the `TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA` cipher should be enabled.
		tls_ecdhe_ecdsa_with_aes256_cbc_sha_ciphers_enabled?: bool

		// Whether the `TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA` cipher should be enabled.
		tls_ecdhe_rsa_with_aes128_cbc_sha_ciphers_enabled?: bool

		// Whether the `TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA` cipher should be enabled.
		tls_ecdhe_rsa_with_aes256_cbc_sha_ciphers_enabled?: bool

		// Whether the `TLS_RSA_WITH_AES_128_CBC_SHA256` cipher should be enabled.
		tls_rsa_with_aes128_cbc_sha256_ciphers_enabled?: bool

		// Whether the `TLS_RSA_WITH_AES_128_CBC_SHA` cipher should be enabled.
		tls_rsa_with_aes128_cbc_sha_ciphers_enabled?: bool

		// Whether the `TLS_RSA_WITH_AES_128_GCM_SHA256` cipher should be enabled.
		tls_rsa_with_aes128_gcm_sha256_ciphers_enabled?: bool

		// Whether the `TLS_RSA_WITH_AES_256_CBC_SHA256` cipher should be enabled.
		tls_rsa_with_aes256_cbc_sha256_ciphers_enabled?: bool

		// Whether the `TLS_RSA_WITH_AES_256_CBC_SHA` cipher should be enabled.
		tls_rsa_with_aes256_cbc_sha_ciphers_enabled?: bool

		// Whether the `TLS_RSA_WITH_AES_256_GCM_SHA384` cipher should be enabled.
		tls_rsa_with_aes256_gcm_sha384_ciphers_enabled?: bool

		// Whether the `TLS_RSA_WITH_3DES_EDE_CBC_SHA` cipher should be enabled for alL
		// TLS versions (1.0, 1.1 and 1.2).
		triple_des_ciphers_enabled?: bool
	})

	#sign_in: close({
		// Whether anonymous users should be redirected to the sign in page.
		enabled!: bool
	})

	#sign_up: close({
		terms_of_service!: matchN(1, [
			_#defs."/$defs/sign_up/$defs/terms_of_service",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/sign_up/$defs/terms_of_service"],
		])

		// Whether users can sign up on the development portal.
		enabled!: bool
	})

	#tenant_access: close({
		// Whether the access to the management API should be enabled.
		enabled!: bool

		// Primary access key for the tenant access information contract.
		primary_key?: string

		// Secondary access key for the tenant access information contract.
		secondary_key?: string

		// The identifier for the tenant access information contract.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#virtual_network_configuration: close({
		// The ID of the subnet that will be used for the API Management.
		subnet_id!: string
	})

	_#defs: "/$defs/additional_location/$defs/virtual_network_configuration": close({
		// The ID of the subnet that will be used for the API Management.
		subnet_id!: string
	})

	_#defs: "/$defs/hostname_configuration/$defs/developer_portal": close({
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

	_#defs: "/$defs/hostname_configuration/$defs/management": close({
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

	_#defs: "/$defs/hostname_configuration/$defs/portal": close({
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

	_#defs: "/$defs/hostname_configuration/$defs/proxy": close({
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

	_#defs: "/$defs/hostname_configuration/$defs/scm": close({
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

	_#defs: "/$defs/sign_up/$defs/terms_of_service": close({
		// Whether the user should be asked for consent during sign up.
		consent_required!: bool

		// Whether Terms of Service should be displayed during sign up.
		enabled!: bool

		// The Terms of Service which users are required to agree to before signing up.
		text?: string
	})
}
