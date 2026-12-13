package res

import "list"

azurerm_frontdoor_custom_https_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_frontdoor_custom_https_configuration")
	close({
		custom_https_configuration?: matchN(1, [
			#custom_https_configuration,
			list.MaxItems(1) & [...#custom_https_configuration],
		])
		timeouts?: #timeouts

		// Whether the HTTPS protocol should be enabled for this custom domain
		// associated with the Front Door.
		custom_https_provisioning_enabled!: bool

		// The ID of the Front Door Frontend Endpoint which this configuration refers to.
		frontend_endpoint_id!: string
		id?:                   string
	})

	#custom_https_configuration: close({
		// The name of the Key Vault Secret representing the full certificate PFX.
		azure_key_vault_certificate_secret_name?: string

		// The version of the Key Vault Secret representing the full certificate PFX.
		azure_key_vault_certificate_secret_version?: string

		// The ID of the Key Vault containing the SSL certificate.
		azure_key_vault_certificate_vault_id?: string

		// Certificate source to encrypt `HTTPS` traffic with.
		certificate_source?: string

		// Minimum client TLS version supported.
		minimum_tls_version?:   string
		provisioning_state?:    string
		provisioning_substate?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
