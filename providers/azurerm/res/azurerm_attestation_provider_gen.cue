package res

azurerm_attestation_provider: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_attestation_provider")
	close({
		timeouts?: #timeouts

		// The URI of the Attestation Service.
		attestation_uri?: string
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Attestation Provider.
		name!: string

		// The base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
		open_enclave_policy_base64?: string

		// A valid X.509 certificate (Section 4 of [RFC4648](https://tools.ietf.org/html/rfc4648)).
		policy_signing_certificate_data?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
		sev_snp_policy_base64?: string

		// The base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
		sgx_enclave_policy_base64?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
		tpm_policy_base64?: string

		// Trust model used for the Attestation Service.
		trust_model?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
