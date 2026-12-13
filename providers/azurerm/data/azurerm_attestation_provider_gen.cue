package data

azurerm_attestation_provider: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_attestation_provider")
	close({
		timeouts?: #timeouts

		// The (Endpoint|URI) of the Attestation Service.
		attestation_uri?: string
		id?:              string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Attestation Provider.
		name!: string

		// The base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
		open_enclave_policy_base64?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
		sev_snp_policy_base64?: string

		// The base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
		sgx_enclave_policy_base64?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
		tpm_policy_base64?: string

		// Trust model used for the Attestation Service.
		trust_model?: string
	})

	#timeouts: close({read?: string})
}
